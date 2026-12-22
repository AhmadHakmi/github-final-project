# Simple Interest Calculator

A small Bash script that calculates simple interest from a principal amount, an annual rate of interest and a time period in years.

## Formula

```
simple interest = principal * rate * time / 100
```

| Input | Meaning |
| --- | --- |
| principal | The amount borrowed or invested |
| rate | Annual rate of interest, in percent |
| time | Time period, in years |

## Usage

You need Bash and `awk`, which come with Linux, macOS and Git Bash on Windows.

```bash
git clone https://github.com/AhmadHakmi/github-final-project.git
cd github-final-project
bash simple-interest.sh
```

Example:

```
Enter the principal amount: 1000
Enter the annual rate of interest (in %): 5
Enter the time period (in years): 2
The simple interest is: 100.00
```

Decimal values are accepted. The script asks again if a value is not a non-negative number.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) and the [Code of Conduct](CODE_OF_CONDUCT.md).

## License

Licensed under the [Apache License 2.0](LICENSE).
