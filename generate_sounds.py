"""
Script to generate xylophone note sounds
Run this script to create sound files for the xylophone app
"""
import wave
import math
import os

def generate_tone(filename, frequency, duration=0.5, sample_rate=44100):
    """Generate a WAV file with a sine wave tone"""
    num_samples = int(sample_rate * duration)
    samples = []
    
    for i in range(num_samples):
        # Generate sine wave
        value = math.sin(2 * math.pi * frequency * i / sample_rate)
        # Apply envelope for natural sound (fade in/out)
        envelope = 1.0
        if i < sample_rate * 0.01:  # Fade in
            envelope = i / (sample_rate * 0.01)
        elif i > num_samples - sample_rate * 0.01:  # Fade out
            envelope = (num_samples - i) / (sample_rate * 0.01)
        
        # Convert to 16-bit integer
        sample = int(value * envelope * 32767)
        samples.append(sample)
    
    # Write WAV file
    with wave.open(filename, 'w') as wav_file:
        wav_file.setnchannels(1)  # Mono
        wav_file.setsampwidth(2)  # 16-bit
        wav_file.setframerate(sample_rate)
        wav_file.writeframes(bytes().join([sample.to_bytes(2, byteorder='little', signed=True) for sample in samples]))

# Create sounds directory if it doesn't exist
os.makedirs('assets/sounds', exist_ok=True)

# Xylophone notes (frequencies in Hz)
# C4, D4, E4, F4, G4, A4, B4
notes = {
    'note1.wav': 261.63,  # C4 - Red
    'note2.wav': 293.66,  # D4 - Orange
    'note3.wav': 329.63,  # E4 - Yellow
    'note4.wav': 349.23,  # F4 - Green
    'note5.wav': 392.00,  # G4 - Teal
    'note6.wav': 440.00,  # A4 - Blue
    'note7.wav': 493.88,  # B4 - Purple
}

print("Generating xylophone sounds...")
for filename, frequency in notes.items():
    filepath = os.path.join('assets/sounds', filename)
    generate_tone(filepath, frequency)
    print(f"Generated {filepath} at {frequency} Hz")

print("\nAll sound files generated successfully!")

