"""Display helpers for the results notebooks 02_jrt_results and 03_jrt_supplement.

The notebooks fit nothing: they show the CSV and figure outputs of the R pipeline
(../R/) as labelled tables and figures for the manuscript. `read_res(name)` looks
for a CSV in results/main, results/supplement and results/data, so the folder
split (main-paper vs supplementary objects) is a reporting classification only.
A file name may exist in only one of these folders (checked on import), so the
search can never pick up a stale copy. `check_run()` checks that all pipeline
scripts ran on the same input.

Which objects go to the main paper, to the supplement or are no longer reported
follows docs/revision_2026-12-08/analysis_specification.md (2026-12-08). Objects that
are no longer reported keep their code, their CSVs and a display cell in a
"Legacy" section of the notebooks.

JRT_RESULTS=<path> reads another results folder (same variable as in R/jrt_functions.R).
"""
import json
import os
import platform
import re
import sys
from datetime import datetime, timezone
from pathlib import Path

import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import matplotlib.image as mpimg
from IPython.display import Markdown

RES = Path(os.environ.get("JRT_RESULTS") or Path(__file__).resolve().parent.parent / "results")
CSV_DIRS = [RES / "main", RES / "supplement", RES / "data"]
FIG_DIRS = [RES / "main" / "figures", RES / "supplement" / "figures"]


def _assert_unique_names(dirs, pattern):
    seen = {}
    for d in dirs:
        for f in d.glob(pattern):
            if f.name in seen:
                raise RuntimeError(f"{f.name} exists in both {seen[f.name]} and {d}: remove the stale copy.")
            seen[f.name] = d


_assert_unique_names(CSV_DIRS, "*.csv")
_assert_unique_names(FIG_DIRS, "*.png")


def check_run(verbose=True):
    """All pipeline scripts must have run on the same input file, and the sample
    sizes must agree across the result files. Raises if not; prints the run."""
    f = RES / "logs" / "run_manifest.csv"
    if not f.exists():
        raise RuntimeError("No results/logs/run_manifest.csv: run the R pipeline (bash run_pipeline.sh).")
    m = pd.read_csv(f, dtype=str)
    missing = {"01_grm", "02_comparison", "03_simulations"} - set(m["script"])
    if missing:
        raise RuntimeError(f"Run manifest lacks {sorted(missing)}: run the whole pipeline.")
    for col in ["input_sha256", "ratings_wide_sha256", "seed", "quick"]:
        if m[col].nunique(dropna=False) != 1:
            raise RuntimeError(f"Pipeline scripts disagree on {col}: {dict(zip(m['script'], m[col]))}. Re-run the pipeline.")
    if m["quick"].iloc[0].upper() == "TRUE":
        raise RuntimeError("The results come from a quick run (JRT_QUICK): not for the paper.")
    d = pd.read_csv(RES / "main" / "design_summary.csv").set_index("quantity")["value"]
    n_p, n_r, n_j = int(float(d["n_products"])), int(float(d["n_ratings"])), int(float(d["n_raters"]))
    fit = pd.read_csv(RES / "main" / "model_fit.csv")
    so = pd.read_csv(RES / "main" / "score_ordering_common.csv")
    checks = {
        "products in every model fit": (fit["n_products"] == n_p).all(),
        "ratings in every model fit": (fit["n_ratings"] == n_r).all(),
        "product scores": len(pd.read_csv(RES / "supplement" / "product_scores.csv")) == n_p,
        "ordering comparison, all products": (so.loc[so["n_ratings_group"] == "all", "n_products"] == n_p).all(),
        "ordering comparison, groups add up": (so[so["n_ratings_group"] != "all"].groupby("comparison")["n_products"].sum() == n_p).all(),
        "ordering comparison, 4 scores x 6 groups, each once": (
            len(so) == 24 and not so.duplicated(["comparison", "n_ratings_group"]).any()
            and set(so["comparison"]) == set(ORDER_LABELS)
            and set(so["n_ratings_group"].astype(str)) == {"1", "2", "3", "4", "5+", "all"}),
        "rater parameters": len(pd.read_csv(RES / "main" / "rater_parameters.csv")) == n_j,
        "raters in Krippendorff's alpha": int(pd.read_csv(RES / "supplement" / "krippendorff_alpha.csv")["n_raters"].iloc[0]) == n_j,
    }
    bad = [k for k, ok in checks.items() if not ok]
    if bad:
        raise RuntimeError(f"Sample sizes disagree with design_summary.csv in: {bad}")
    if verbose:
        r = m.iloc[0]
        print(f"Run of {m['finished'].min()} to {m['finished'].max()}; input SHA-256 {r['input_sha256'][:12]}…; "
              f"code {str(r['git_commit'])[:7]}{' (R code modified since that commit)' if str(r['r_code_modified_since_commit']).upper() == 'TRUE' else ''}; seed {r['seed']}.")
        print(f"{n_r:,} ratings, {n_p:,} products, {n_j} raters in every output checked.")
        print(r["packages"] + f"; R {r['r_version']}")


def write_python_session_info():
    """Record the Python environment that rendered the display notebooks."""
    from importlib.metadata import version, PackageNotFoundError
    pk = {}
    for name in ["numpy", "pandas", "matplotlib", "tabulate", "nbconvert", "ipykernel"]:
        try:
            pk[name] = version(name)
        except PackageNotFoundError:
            pk[name] = "not installed"
    info = {"rendered_utc": datetime.now(timezone.utc).isoformat(timespec="seconds"),
            "python_version": sys.version, "platform": platform.platform(), "package_versions": pk}
    (RES / "logs").mkdir(parents=True, exist_ok=True)
    (RES / "logs" / "session_info_python_display.json").write_text(json.dumps(info, indent=2))


def _missing(name):
    return Markdown(f"_Not available yet: `{name}` (run the R pipeline)._")


def find_res(name, dirs=CSV_DIRS):
    for d in dirs:
        if (d / name).exists():
            return d / name
    return None


def read_res(name):
    f = find_res(name)
    return pd.read_csv(f) if f is not None else None


# --- number and header formatting (display only; the CSVs keep the raw values) ----
def fmt_cell(v, digits=3, p_value=False, decimals=False):
    # Whole numbers without decimals (unless the column holds non-integer values:
    # decimals=True), p-values below .001 as "< .001" (APA), missing values as an en dash.
    if v is None or (isinstance(v, float) and pd.isna(v)) or (isinstance(v, str) and v in ("", "NA", "nan")):
        return "–"
    if isinstance(v, (bool, np.bool_)):
        return str(v)
    try:
        x = float(v)
    except (TypeError, ValueError):
        return str(v).replace("|", r"\|")  # a bare | would split the Markdown cell
    if p_value:
        return "< .001" if x < 0.001 else f"{x:.3f}"
    if x.is_integer() and not decimals:
        return f"{int(x):,}"
    return f"{x:,.{digits}f}"


# Columns that mix counts and fractions row by row (quantity/value tables) are
# formatted cell by cell; other columns with any non-integer value show decimals throughout.
MIXED_COLUMNS = {"value", "final_data", "all_raters", "estimate"}


def tidy(df, digits=3):
    out = df.copy().astype(object)
    for col in out.columns:
        is_p = col == "p" or col.startswith("p_")
        num = pd.to_numeric(df[col], errors="coerce") if df[col].dtype != bool else None
        decimals = (col not in MIXED_COLUMNS and num is not None and num.notna().any()
                    and not (num.dropna() % 1 == 0).all())
        out[col] = [fmt_cell(v, digits, is_p, decimals) for v in df[col]]
    return out


HEADERS = {
    "rater_id": "Rater", "n_ratings": "Ratings by rater", "ratings_per_product": "Ratings per product",
    "ratings_total": "Ratings (total)", "n_products": "Products", "n_raters": "Raters",
    "reason": "Reason", "quantity": "Quantity", "value": "Value", "estimate": "Estimate", "se": "SE",
    "ci_low": "95% CI lower", "ci_high": "95% CI upper", "note": "Note", "model": "Model",
    "n_categories_used": "Categories used", "missing_categories": "Missing categories",
    "internal_gap": "Internal gap", "method": "Method", "quadpts": "Quadrature points",
    "se_type": "SE type", "tol": "Tolerance", "converged": "Converged", "iterations": "Iterations",
    "information_matrix_pd": "Information matrix positive definite", "logLik": "Log-likelihood",
    "npar": "Parameters", "infit": "Infit", "outfit": "Outfit", "S_X2": "S-X²", "df_S_X2": "df",
    "p_S_X2": "p", "n_imputations": "Imputations", "rater_1": "Rater 1", "rater_2": "Rater 2",
    "n_common": "Shared products", "q3": "Q3", "q3_minus_mean": "Q3 minus mean Q3",
    "overlap_flag": "Overlap", "flag_q3": "Flagged", "statistic": "Statistic", "computable": "Computable",
    "rater_pairs": "Rater pairs", "rater_pairs_without_overlap": "Rater pairs without shared products",
    "info_weighted_area": "Information per rating", "theta_at_max": "θ at maximum",
    "info_max": "Maximum information", "share_weighted": "Share of panel information",
    "share_at_theta_-2": "Share at θ = −2", "share_at_theta_-1": "Share at θ = −1",
    "share_at_theta_+0": "Share at θ = 0", "share_at_theta_+1": "Share at θ = 1",
    "share_at_theta_+2": "Share at θ = 2", "n_draws": "Draws", "n_draws_rejected": "Draws rejected",
    "rel_post_mean": "Mean rel_post", "rel_post_median": "Median rel_post",
    "rel_info_mean": "Mean rel_info", "psd_mean": "Mean PSD", "software": "Software", "family": "Family",
    "delta_AIC": "ΔAIC", "delta_BIC": "ΔBIC", "delta_SABIC": "ΔSABIC", "comparison": "Comparison",
    "X2": "χ²", "df_expected_formula": "df if all categories used",
    "df_matches_formula": "df equal", "pearson": "Pearson r", "spearman": "Spearman ρ",
    "mean_abs_percentile_shift": "Mean percentile shift",
    "p95_abs_percentile_shift": "95th percentile of shift", "max_abs_percentile_shift": "Maximum shift",
    "share_products_changing_quintile": "Share changing quintile",
    "share_products_changing_quintile_by_2_or_more": "Share changing ≥ 2 quintiles",
    "final_data": "Final data", "all_raters": "All raters", "n_steps": "Steps", "ordered": "Ordered",
    "n_reversals": "Reversals", "steps": "Step parameters", "latent_variance": "Latent variance",
    "marginal_reliability": "Marginal reliability", "marginal_rxx_mirt": "marginal_rxx (mirt)",
    "empirical_rxx": "Empirical reliability", "index": "Index", "refers_to": "Refers to",
    "ci_or_note": "CI or note", "n_boot": "Bootstrap replications", "n_boot_failed": "Failed replications",
    "kendall_tau_b": "Kendall's τ-b", "share_discordant_pairs": "Share of pairs in reversed order",
    "mean_theta_range_same_raw_mean": "Mean θ̂ range at equal raw mean",
    "max_theta_range_same_raw_mean": "Maximum θ̂ range at equal raw mean",
    "k": "Ratings per product (k)", "empirical": "Empirical reliability [95% range]",
    "true_r2": "Squared correlation with true θ", "mean_rel_post": "Mean rel_post",
    "index_value": "Value", "design": "Design", "n_products_topped_up": "Products topped up",
    "n_ratings_added": "Ratings added", "n_reps": "Replications", "observed_mean_rel_post": "Observed mean rel_post",
    "simulated_empirical": "Simulated empirical reliability [95% range]",
    # reporting views of 2026-12-08
    "n_ratings_group": "Ratings per product", "share_strict_reversal": "Share of pairs in reversed order",
    "n_pairs_eligible": "Pairs with different alternative scores", "n_strict_reversal": "Pairs in reversed order",
    "n_ref_tie": "Pairs tied in the GRM score", "share_ref_tie": "Share tied in the GRM score",
    "n_pairs_total": "All pairs", "n_alt_tie": "Pairs tied in the alternative score",
    "n_pairs_untied_raw": "Pairs with different raw means", "n_grm_ties": "Pairs tied in the GRM score",
    "n_draws_attempted": "Draws attempted", "share_draws_rejected": "Share rejected",
    "psd_median": "Median PSD", "true_r": "Correlation with true θ",
    "n_attempts_invalid": "Attempts invalid for this rater", "share_attempts_invalid": "Share of attempts",
    "n_slope_not_positive": "Slope not positive", "n_intercepts_not_ordered": "Intercepts not ordered",
    "n_rejections_sole_cause": "Rejections caused by this rater alone",
}
for _k in range(1, 8):
    HEADERS[f"cat_{_k}"] = f"Category {_k}"

# Readable values for code names in table cells (display only).
VALUES = {"M1_RSM": "M1 (rating-scale MFRM)", "M2_PCM": "M2 (partial-credit MFRM)", "M3_GPCM": "M3 (GPCM)", "GRM": "GRM",
          "rm_facets_default_grid": "M1, sirt default grid", "pearson": "Pearson", "spearman": "Spearman",
          "raw_mean": "Raw mean rating"}


def readable_text(v):
    # code names in cells -> words; thousands separators in counts inside notes
    v = v.replace("_", " ")
    return re.sub(r"(?<![\d.,])(\d{1,3})(\d{3})(?= (common|replications|products|ratings))", r"\1,\2", v)


def pretty_values(df):
    out = df.copy()
    for col in out.columns:
        out[col] = [VALUES.get(v, readable_text(v)) if isinstance(v, str) else v for v in out[col]]
    return out


def pretty_headers(df):
    return df.rename(columns=lambda c: HEADERS.get(c, VALUES.get(c, c.replace("_", " "))))


def power_of_ten(x):
    # e.g. 1e-4 -> "10⁻⁴" (a string, so the number formatting leaves it alone)
    return "10" + str(int(round(np.log10(x)))).translate(str.maketrans("-0123456789", "⁻⁰¹²³⁴⁵⁶⁷⁸⁹"))


def est_ci(d, est, low, high, digits=2):
    # "estimate [low, high]" in one cell, for compact tables.
    return [f"{e:.{digits}f} [{l:.{digits}f}, {h:.{digits}f}]" for e, l, h in zip(d[est], d[low], d[high])]


def est_se(d, cols, digits=2):
    # "estimate (SE)" in one cell, for compact parameter tables.
    out = d.copy()
    for c in cols:
        out[c] = [("–" if pd.isna(e) else f"{e:.{digits}f} ({s:.{digits}f})") for e, s in zip(d[c], d[f"{c}_se"])]
    return out.drop(columns=[f"{c}_se" for c in cols])


def r3(x):
    # three decimals without the leading zero for bounded statistics (display only)
    t = f"{x:.3f}"
    return t.replace("0.", ".", 1) if abs(x) < 1 else t


def md_table(df, widths=None):
    # widths: relative column widths (one number per column) for wide tables. Pandoc takes
    # the widths of a pipe table from the number of dashes in the separator row.
    md = df.to_markdown(index=False, disable_numparse=True)
    if widths is not None:
        assert len(widths) == df.shape[1], "one width per column"
        lines = md.split("\n")
        lines[1] = "|" + "|".join(":" + "-" * int(w) for w in widths) + "|"
        md = "\n".join(lines)
    return Markdown(md)


def show_table(name, fn=None, digits=3, widths=None):
    # Markdown table without the index column, for embedding in the manuscript.
    df = read_res(name)
    if df is None:
        return _missing(name)
    if fn is not None:
        df = fn(df)
    return md_table(pretty_headers(pretty_values(tidy(df, digits))), widths)


def show_png(name, width=8):
    f = find_res(name, FIG_DIRS)
    if f is None:
        return _missing(name)
    img = mpimg.imread(f)
    dpi = img.shape[1] / width  # one figure pixel per image pixel: no resampling of the R figure
    fig, ax = plt.subplots(figsize=(width, width * img.shape[0] / img.shape[1]), dpi=dpi)
    ax.imshow(img)
    ax.axis("off")
    fig.tight_layout(pad=0)
    plt.show()


# --- plot style for the figures drawn in the notebooks (Okabe-Ito, colour-blind safe) ----
C = dict(blue="#0072B2", orange="#E69F00", green="#009E73", red="#D55E00",
         sky="#56B4E9", purple="#CC79A7", grey="#7F7F7F", ink="#222222")
PLOT_STYLE = {
    "axes.spines.top": False, "axes.spines.right": False,
    "axes.grid": True, "grid.color": "#E5E5E5", "grid.linewidth": 0.6,
    "axes.axisbelow": True, "axes.edgecolor": "#888888",
    "axes.labelcolor": C["ink"], "xtick.color": "#444444", "ytick.color": "#444444",
    "font.size": 9.5, "axes.titlesize": 10.5, "legend.frameon": False,
}


# --- composite tables --------------------------------------------------------------
def naive_indices():
    cr, ka = read_res("cronbach_alpha.csv"), read_res("krippendorff_alpha.csv")
    if cr is None or ka is None:
        return None
    return pd.concat([
        pd.DataFrame({"index": "Cronbach's alpha: " + cr["variant"], "value": cr["raw_alpha"],
                      "ci_low": cr.get("ci_low"), "ci_high": cr.get("ci_high"), "n_raters": cr["n_raters"],
                      "n_products": cr["n_products_contributing"],
                      "n_boot": cr.get("n_boot"), "n_boot_failed": cr.get("n_boot_failed")}),
        pd.DataFrame({"index": "Krippendorff's alpha (ordinal)", "value": ka["alpha"],
                      "ci_low": ka["ci_low"], "ci_high": ka["ci_high"], "n_raters": ka["n_raters"],
                      "n_products": ka["n_pairable_units"],
                      "n_boot": ka.get("n_boot"), "n_boot_failed": ka.get("n_boot_failed")}),
    ], ignore_index=True)


def with_min4_row(d):
    # Adds the simulated "at least 4 ratings per product" design (reliability_min_ratings.csv)
    # below the empirical reliability of the actual scores. Display only.
    m = read_res("reliability_min_ratings.csv")
    if m is None or "min_4" not in set(m["design"]):
        return d
    r = m.set_index("design").loc["min_4"]
    row = pd.DataFrame([{"index": "GRM: empirical marginal reliability, at least 4 ratings per product (simulated)",
                         "refers_to": "actual design topped up to at least 4 ratings per product",
                         "value": r["empirical"],
                         "ci_or_note": f"95% range [{r['empirical_q025']:.3f}, {r['empirical_q975']:.3f}], {int(r['n_reps'])} replications; "
                                       f"{int(r['n_ratings_added']):,} ratings added to {int(r['n_products_topped_up']):,} products"}])
    i = d.index[d["index"] == "GRM: empirical marginal reliability"]
    pos = (int(i[0]) + 1) if len(i) else len(d)
    return pd.concat([d.iloc[:pos], row, d.iloc[pos:]], ignore_index=True)


# --- reporting views of 2026-12-08 (analysis_specification.md) -----------------------
def ci_text(lo, hi):
    return "–" if pd.isna(lo) or pd.isna(hi) else f"[{r3(lo)}, {r3(hi)}]"


def reliability_main():
    """Compact main-paper view: the three quantities that answer RQ1, each with what it
    refers to. Full-panel estimate and interval both come from the theta grid
    (reliability_ci.csv), so that they belong together; mirt::marginal_rxx is the check."""
    ci, ka = read_res("reliability_ci.csv"), read_res("krippendorff_alpha.csv")
    if ci is None or ka is None:
        return None
    ci = ci.set_index("quantity")
    e, f, k = ci.loc["empirical_marginal_reliability"], ci.loc["model_based_marginal_reliability"], ka.iloc[0]
    cond = f"conditional 95% interval, {int(e['n_draws'])} accepted parameter draws"
    boot = (f"95% bootstrap CI over products, {int(k['n_boot']):,} replications" if int(k["n_boot"]) > 0
            else "no bootstrap in this run")
    return pd.DataFrame({
        "Quantity": ["Empirical marginal reliability of the GRM scores", "Krippendorff's α (ordinal)",
                     "Full-panel marginal reliability (model-based)"],
        "Refers to": ["the product scores obtained with the actual ratings",
                      "agreement of single ratings, raters interchangeable",
                      "a hypothetical product rated by all raters; reference value"],
        "Estimate": [r3(e["estimate"]), r3(k["alpha"]), r3(f["estimate"])],
        "95% interval": [ci_text(e["ci_low"], e["ci_high"]), ci_text(k["ci_low"], k["ci_high"]), ci_text(f["ci_low"], f["ci_high"])],
        "Interval": [cond, boot, cond],
    })


def precision_by_n():
    """Supplementary view: conditional precision by number of ratings (no rel_info)."""
    ps = read_res("product_scores.csv")
    if ps is None:
        return None
    g = ps.groupby("n_ratings")
    return pd.DataFrame({"ratings_per_product": g.size().index, "n_products": g.size().values,
                         "psd_mean": g["psd"].mean().values, "psd_median": g["psd"].median().values,
                         "rel_post_mean": g["rel_post"].mean().values, "rel_post_median": g["rel_post"].median().values})


def crossed_block_alpha():
    """Supplementary view: Cronbach's alpha of the largest fully crossed block only."""
    cr = read_res("cronbach_alpha.csv")
    if cr is None:
        return None
    b = cr[cr["variant"].str.startswith("fully crossed")].iloc[0]
    return pd.DataFrame({"Index": ["Cronbach's α, largest fully crossed block"], "Estimate": [r3(b["raw_alpha"])],
                         "95% bootstrap CI": [ci_text(b["ci_low"], b["ci_high"])],
                         "Raters": [b["raters_removed"].replace("block raters: ", "").replace(";", ", ")],
                         "Products": [f"{int(b['n_products_contributing']):,}"],
                         "Bootstrap replications": [f"{int(b['n_boot']):,}"]})


ORDER_LABELS = {"raw_mean": "Raw mean rating", "M1_RSM": "M1 (rating-scale MFRM)",
                "M2_PCM": "M2 (partial-credit MFRM)", "M3_GPCM": "M3 (GPCM)"}


def score_ordering_view(full=False):
    """Common ordering comparison of every alternative score with the GRM score.
    Both views: groups 1, 2, 3, 4, 5+ and, after them, the pooled row for all products
    (which includes pairs of products with different numbers of ratings), with tau-b and the
    share of reversed pairs. full=True adds the pair counts (supplement)."""
    d = read_res("score_ordering_common.csv")
    if d is None:
        return None
    out = pd.DataFrame({"Alternative score": d["comparison"].map(ORDER_LABELS).fillna(d["comparison"]),
                        "Ratings per product": d["n_ratings_group"].replace({"all": "All"}),
                        "Products": d["n_products"].map("{:,}".format),
                        "Kendall's τ-b with GRM score": d["kendall_tau_b"].map(r3),
                        "Share of pairs in reversed order": d["share_strict_reversal"].map(r3)})
    if full:
        out["Pairs with different alternative scores"] = d["n_pairs_eligible"].map("{:,}".format)
        out["Pairs in reversed order"] = d["n_strict_reversal"].map("{:,}".format)
        out["Pairs tied in the GRM score"] = d["n_ref_tie"].map("{:,}".format)
        out["Pairs tied in the alternative score"] = d["n_alt_tie"].map("{:,}".format)
    return out


# --- alternative rater figures for author review (schemes 2 and 3) ---------------------
# One colour rule in every panel: the sign of the rater's M1 severity. Edit here.
SEVERITY_COLORS = {"strict": C["orange"], "lenient": C["blue"]}  # severity > 0 / severity <= 0
SEVERITY_LABELS = {"strict": "Positive M1 severity (stricter)", "lenient": "Zero or negative M1 severity (more lenient)"}
INTERVAL_GREY = "#BBBBBB"


def rater_plot_frame():
    """One row per retained rater for the aligned rater figures: M1 severity, raw mean,
    GRM discrimination and average information, joined by rater_id. Raises if a file is
    missing, a rater is missing or doubled in any file, or the rating counts disagree.
    Order: average information descending, then discrimination descending, then rater ID;
    y = 0 is the top row."""
    files = ["rater_parameters_by_model.csv", "design_summary_raters.csv", "rater_parameters.csv",
             "rater_information_ci.csv", "design_summary.csv"]
    sv, dr, rp, ic, ds = (read_res(f) for f in files)
    lacking = [f for f, x in zip(files, (sv, dr, rp, ic, ds)) if x is None]
    if lacking:
        raise RuntimeError(f"Rater figures: result files not found: {lacking}")
    sv = sv[(sv["model"] == "M1_RSM") & (sv["parameter"] == "b_rater")][["rater_id", "estimate", "se"]].rename(
        columns={"estimate": "severity", "se": "severity_se"})
    dr = dr[["rater_id", "n_ratings", "mean"]].rename(columns={"mean": "raw_mean"})
    rp = rp[["rater_id", "a", "a_se", "n_ratings"]].rename(columns={"n_ratings": "n_ratings_parameters"})
    ic = ic[["rater_id", "info_weighted_area", "info_ci_low", "info_ci_high", "n_ratings"]].rename(
        columns={"n_ratings": "n_ratings_information"})
    n_j = int(float(ds.set_index("quantity")["value"]["n_raters"]))
    ids = set(dr["rater_id"])
    for name, x in [("M1 severity", sv), ("raw means", dr), ("GRM parameters", rp), ("rater information", ic)]:
        if len(x) != n_j or x["rater_id"].duplicated().any() or set(x["rater_id"]) != ids:
            raise RuntimeError(f"Rater figures: {name} do not hold each of the {n_j} retained raters exactly once.")
    d = sv.merge(dr, on="rater_id", validate="one_to_one").merge(rp, on="rater_id", validate="one_to_one").merge(
        ic, on="rater_id", validate="one_to_one")
    if len(d) != n_j:
        raise RuntimeError(f"Rater figures: {len(d)} raters after joining, expected {n_j}.")
    if not ((d["n_ratings"] == d["n_ratings_parameters"]) & (d["n_ratings"] == d["n_ratings_information"])).all():
        raise RuntimeError("Rater figures: numbers of ratings per rater disagree between the result files.")
    cols = ["severity", "severity_se", "raw_mean", "a", "a_se", "info_weighted_area", "info_ci_low", "info_ci_high"]
    if d[cols].isna().any().any():
        raise RuntimeError("Rater figures: missing values in the rater estimates or intervals.")
    d = d.sort_values(["info_weighted_area", "a", "rater_id"], ascending=[False, False, True]).reset_index(drop=True)
    d["y"] = np.arange(len(d))
    d["group"] = np.where(d["severity"] > 0, "strict", "lenient")
    d["color"] = d["group"].map(SEVERITY_COLORS)
    return d


def _rater_axis(ax, d, letter, xlabel):
    # Call once per group of shared-y axes for the limits and tick labels (they are shared).
    ax.set_ylim(len(d) - .4, -.6)  # y = 0 (highest information) at the top
    ax.set_yticks(d["y"], d["rater_id"], fontsize=7.5)
    _rater_panel(ax, letter, xlabel)


def _rater_panel(ax, letter, xlabel):
    ax.set_title(letter, loc="left", fontweight="bold")
    ax.set_xlabel(xlabel)
    ax.grid(axis="y", visible=False)


def panel_severity(ax, d):
    """M1 severity with 95% Wald intervals (estimate ± 1.96 SE); line at 0 = average rater."""
    ax.errorbar(d["severity"], d["y"], xerr=1.96 * d["severity_se"], fmt="none", ecolor=INTERVAL_GREY, elinewidth=1.4)
    ax.scatter(d["severity"], d["y"], c=d["color"], s=24, zorder=3)
    ax.axvline(0, color=C["grey"], lw=1)


def panel_discrimination(ax, d):
    """GRM discrimination with 95% Wald intervals (estimate ± 1.96 SE); dashed line = median."""
    ax.errorbar(d["a"], d["y"], xerr=1.96 * d["a_se"], fmt="none", ecolor=INTERVAL_GREY, elinewidth=1.4)
    ax.scatter(d["a"], d["y"], c=d["color"], s=24, zorder=3)
    ax.axvline(d["a"].median(), ls="--", color=C["grey"], lw=1)


def panel_information(ax, d):
    """Average information per rating with the exported conditional 95% intervals; point
    area grows with the square root of the rater's number of ratings."""
    ax.hlines(d["y"], d["info_ci_low"], d["info_ci_high"], color=INTERVAL_GREY, lw=1.4)
    ax.scatter(d["info_weighted_area"], d["y"], c=d["color"], zorder=3,
               s=8 + 70 * np.sqrt(d["n_ratings"] / d["n_ratings"].max()))


def panel_raw_mean(ax, d):
    """Raw mean rating as one horizontal bar per rater on the 1-7 rating axis."""
    ax.barh(d["y"], d["raw_mean"] - 1, left=1, color=d["color"], alpha=.75, height=.65)
    ax.set_xlim(1, 7)


def _severity_legend(fig):
    from matplotlib.lines import Line2D
    fig.legend(handles=[Line2D([], [], marker="o", ls="none", color=SEVERITY_COLORS[k], label=SEVERITY_LABELS[k])
                        for k in ["strict", "lenient"]], loc="outside lower center", ncol=2)


def plot_rater_scheme2(d=None):
    """Scheme 2 (author review): discrimination (A) and information (B) above, severity (C)
    with the raw-mean bars attached (D) below. Same rater order and colours in all panels."""
    d = rater_plot_frame() if d is None else d
    with plt.rc_context(PLOT_STYLE):
        fig = plt.figure(figsize=(7, 9.3), layout="constrained")
        gs = fig.add_gridspec(2, 1)
        g1, g2 = gs[0].subgridspec(1, 2, wspace=.04), gs[1].subgridspec(1, 2, width_ratios=[1.6, 1], wspace=.04)
        a = fig.add_subplot(g1[0]); b = fig.add_subplot(g1[1], sharey=a)
        c = fig.add_subplot(g2[0]); e = fig.add_subplot(g2[1], sharey=c)
        panel_discrimination(a, d); panel_information(b, d); panel_severity(c, d); panel_raw_mean(e, d)
        _rater_axis(a, d, "A", "GRM discrimination a")
        _rater_panel(b, "B", "GRM information per rating")
        _rater_axis(c, d, "C", "M1 severity (logits): lenient ← 0 → strict")
        _rater_panel(e, "D", "Raw mean rating")
        for ax in (b, e):
            ax.tick_params(labelleft=False)
        _severity_legend(fig)
        plt.show()


def plot_rater_scheme3(d=None):
    """Scheme 3 (author review): severity (A), discrimination (B) and information (C) as
    three forest plots on one rater axis. Same rater order and colours as scheme 2."""
    d = rater_plot_frame() if d is None else d
    with plt.rc_context(PLOT_STYLE):
        fig, (a, b, c) = plt.subplots(1, 3, figsize=(7.2, 6.6), sharey=True, layout="constrained")
        panel_severity(a, d); panel_discrimination(b, d); panel_information(c, d)
        _rater_axis(a, d, "A", "M1 severity (logits)")
        _rater_panel(b, "B", "GRM discrimination a")
        _rater_panel(c, "C", "GRM information per rating")
        for ax in (b, c):
            ax.tick_params(labelleft=False)
        _severity_legend(fig)
        plt.show()


def show_df(df, name="result", widths=None):
    return _missing(name) if df is None else md_table(df, widths)


# --- diagnostic sensitivity analyses (R/04_diagnostics.R, added 2026-12-08) -----------
DIAGNOSTICS = {"04_common_support_sensitivity": {}, "05_transformed_draw_sensitivity": {"n_draws": 200},
               "06_fit_model_reference": {"n_reps": 100}}


def check_diagnostics(verbose=True):
    """The diagnostic outputs must belong to the run in run_manifest.csv: same input,
    same rating matrix, same seed, full (not quick) replication counts. Raises if not."""
    f = RES / "logs" / "diagnostic_manifest.csv"
    if not f.exists():
        raise RuntimeError("No results/logs/diagnostic_manifest.csv: run bash run_diagnostics.sh.")
    d = pd.read_csv(f, dtype=str).set_index("script")
    run = pd.read_csv(RES / "logs" / "run_manifest.csv", dtype=str).iloc[0]
    missing = set(DIAGNOSTICS) - set(d.index)
    if missing:
        raise RuntimeError(f"Diagnostic manifest lacks {sorted(missing)}: run bash run_diagnostics.sh.")
    for name, counts in DIAGNOSTICS.items():
        r = d.loc[name]
        for col in ["input_sha256", "ratings_wide_sha256", "seed"]:
            if r[col] != run[col]:
                raise RuntimeError(f"Diagnostic {name} was computed on another {col} than the pipeline run: re-run run_diagnostics.sh.")
        if r["quick"].upper() == "TRUE":
            raise RuntimeError(f"Diagnostic {name} comes from a quick run (JRT_QUICK): not for the paper.")
        for col, n in counts.items():
            if int(float(r[col])) != n:
                raise RuntimeError(f"Diagnostic {name}: {col} is {r[col]}, expected {n}.")
    nr = read_res("nonrecognition_summary.csv")
    if nr is None:
        raise RuntimeError("No nonrecognition_summary.csv: run bash run_diagnostics.sh.")
    if nr.set_index("quantity")["value"]["ratings_wide_sha256"] != run["ratings_wide_sha256"]:
        raise RuntimeError("The non-recognition summary was computed with another rating matrix: re-run run_diagnostics.sh.")
    if verbose:
        print(f"Diagnostics of {d['finished'].min()} to {d['finished'].max()} on the rating matrix of the pipeline run; "
              f"{DIAGNOSTICS['05_transformed_draw_sensitivity']['n_draws']} draws per method, "
              f"{DIAGNOSTICS['06_fit_model_reference']['n_reps']} simulated data sets.")


def minus(t):
    return t.replace("-", "−")  # typographic minus in table cells


def nonrecognition_by_type():
    """Supplementary view: submitted rows and non-recognition flags by recorded event type."""
    d = read_res("nonrecognition_by_type.csv")
    if d is None:
        return None
    return pd.DataFrame({"Recorded event type": d["type"], "Submitted rows": d["submitted_rows"].map("{:,}".format),
                         "Non-recognition flags": d["flags"].map("{:,}".format),
                         "Flagged (%)": (100 * d["proportion"]).map("{:.1f}".format)})


def fit_reference_view():
    """Supplementary view: observed fit diagnostics next to their distribution over data
    sets simulated from the fitted GRM on the realised design (replicate quantiles)."""
    d = read_res("fit_model_reference_summary.csv")
    if d is None:
        return None
    d = d.set_index("diagnostic")
    a, q, c = d.loc["raters_flagged_infit_or_outfit"], d.loc["mean_q3"], d.loc["q3_pairs_flagged"]
    count = lambda r: f"{r['simulated_q025']:.0f}–{r['simulated_q975']:.0f}"
    return pd.DataFrame({
        "Diagnostic": ["Raters flagged by infit or outfit (outside .7–1.3)", "Mean Q3", "Centred Q3 flags"],
        "Observed": [f"{a['observed']:.0f}", minus(r3(q["observed"])), f"{c['observed']:.0f}"],
        "Simulated mean": [f"{a['simulated_mean']:.1f}", minus(r3(q["simulated_mean"])), f"{c['simulated_mean']:.1f}"],
        "95% replicate range": [count(a), minus(ci_text(q["simulated_q025"], q["simulated_q975"])), count(c)]})


def draw_sensitivity_view():
    """Supplementary view: conditional 95% intervals from the replayed accepted draws and
    from the transformed-parameter draws."""
    d = read_res("transformed_draw_reliability_sensitivity.csv")
    if d is None:
        return None
    d = d.set_index("quantity")
    rows = [("Empirical reliability (with product resampling)", "empirical_reliability_with_product_resampling", 3),
            ("Empirical reliability (parameter draws only)", "empirical_reliability_parameter_draws_only", 3),
            ("Full-panel reliability", "full_panel_reliability", 4)]
    ci = lambda lo, hi, k: "[" + f"{lo:.{k}f}".replace("0.", ".", 1) + ", " + f"{hi:.{k}f}".replace("0.", ".", 1) + "]"
    return pd.DataFrame({"Quantity": [r[0] for r in rows],
                         "Accepted-draw replay": [ci(d.loc[q, "accepted_ci_low"], d.loc[q, "accepted_ci_high"], k) for _, q, k in rows],
                         "Transformed draws": [ci(d.loc[q, "transformed_ci_low"], d.loc[q, "transformed_ci_high"], k) for _, q, k in rows]})


def common_support_fit():
    """Supplementary view: the four models refitted on the raters who used all categories."""
    d = read_res("common_support_model_fit.csv")
    if d is None:
        return None
    return pd.DataFrame({"Model": d["model"], "Parameters": d["npar"].map("{:,}".format),
                         "AIC": d["AIC"].map("{:,.1f}".format), "BIC": d["BIC"].map("{:,.1f}".format)})
