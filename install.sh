if [ -d "$PWD/release" ]; then
    echo "release dir "$PWD/release" already exists, aborting."
    exit 1
fi

mkdir -p release/mfl_data
cd release/mfl_data

platform=ubuntu-x86_64
# platform=macos
# platform=windows

wget https://github.com/Simon-L/libMfxFaust/releases/download/Nightly/libMfxFaust-$platform.tar.gz
wget https://github.com/Simon-L/mfx-base-app/releases/download/Nightly/mfx-base-app-$platform.tar.gz

7z x mfx-base-app-$platform.tar.gz
7z x mfx-base-app-$platform.tar
rm mfx-base-app-$platform.tar.gz mfx-base-app-$platform.tar

7z x libMfxFaust-$platform.tar.gz
7z x libMfxFaust-$platform.tar
rm libMfxFaust-$platform.tar.gz libMfxFaust-$platform.tar

mv *.so *.dll *.dylib bin/  2>/dev/null
rm *.lib *.exp 2>/dev/null

cp -r ../../mfx ./app/
cp ../../main.lua ./app/main.lua
cp ../../run.sh .
rm app.sh

git clone https://github.com/grame-cncm/faustlibraries

cd ..

cp ../mfl .
chmod +x mfl

tar -czf ../MfxFaust.lua-v0.1.tar.gz *