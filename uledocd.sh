#!/usr/bin/env bash

# If you need a venv or if you want to always keep uledocd up-to-date you
# can install and run uledocd by running this shell script ebery time. It
# will work on macOS or Linux. Set this script as executable if needed,
# and then run it. It will install or update uledocd and its required
# modules, and then launch the GUI. You do need to have Python 3.10 or
# later for this script to work.

if [[ "$OSTYPE" == "darwin"* ]]; then
	_data_dir="${HOME}/Library/Application Support/uledocd"
else
	_data_dir="${HOME}/.local/share/uledocd"
fi

_venv_dir="${_data_dir}/venv"

echo
echo "Data directory: ${_data_dir}"
echo "Virtual environment directory: ${_venv_dir}"
echo

if [[ ! -d "${_data_dir}" ]]; then
	mkdir "${_data_dir}" || {
		echo "Failed to create data directory: ${_data_dir}" >&2
		return 1 2>/dev/null || exit 1
	}
fi

if [[ ! -d "${_venv_dir}" ]]; then
	python3 -m venv "${_venv_dir}" || {
		echo "Failed to create virtual environment: ${_venv_dir}" >&2
		return 1 2>/dev/null || exit 1
	}
fi

if [[ ! -f "${_venv_dir}/bin/activate" ]]; then
	echo "Virtual environment not found: ${_venv_dir}" >&2
	return 1 2>/dev/null || exit 1
fi

source "${_venv_dir}/bin/activate"
pip3 install --upgrade pip
pip3 install --upgrade uledocd
uledocd
