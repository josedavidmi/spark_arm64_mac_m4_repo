from pyspark.sql import SparkSession


def main() -> None:
    spark = (
        SparkSession.builder
        .appName("mac-m4-arm64-test-job")
        .master("spark://spark-master:7077")
        .config("spark.driver.host", "spark-notebook")
        .config("spark.driver.bindAddress", "0.0.0.0")
        .getOrCreate()
    )

    print("Spark version:", spark.version)

    df = spark.range(1_000_000)
    print("Count:", df.count())

    result = spark.range(0, 100).withColumnRenamed("id", "number")
    result.show(10, truncate=False)

    spark.stop()


if __name__ == "__main__":
    main()
