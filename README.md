# 🧪 Lab 5 – Edge Detection and Segmentation

**Course:** Mathematical Algorithms (4EFA8130)  
**Author:** *<Your Name>*  
**Institution:** Savonia University of Applied Sciences  

---

## 🎯 Learning Outcomes

- Relate image **edges** to **high-frequency** components.  
- Apply **gradient-based** (Sobel, Prewitt) and **zero-crossing** (LoG) operators.  
- Perform **automatic thresholding (Otsu)** and **region segmentation**.  

---

## 🧰 Methods and Tools

All experiments were carried out in **MATLAB/Octave**, using:
- `edge()` for Sobel, Prewitt, Canny, and LoG operators  
- `graythresh()` (Otsu’s method)  
- `imbinarize()` for thresholding  
- `bwlabel()` and `label2rgb()` for region labeling  

---

## 🧪 Step-by-Step Results

### 1️⃣ Gradient-Based Operators
Two first-order derivative masks were tested:

| Operator | Description | Typical Result |
|-----------|--------------|----------------|
| **Sobel** | Emphasizes horizontal & vertical gradients with 3×3 kernels | Slightly thicker edges |
| **Prewitt** | Simpler kernel with equal weights | Less contrast, thicker borders |

📸 **Figure 1:** `Sobel | Prewitt edges`

---

### 2️⃣ Canny Edge Detector
Canny is a **multi-stage** algorithm:
1. Gaussian smoothing → noise suppression  
2. Gradient magnitude & direction  
3. Non-maximum suppression (thin edges)  
4. Double threshold + hysteresis tracking  

→ Produces the **thinnest, cleanest, most continuous edges**.

📸 **Figure 2:** `Canny edges`

---

### 3️⃣ Laplacian of Gaussian (LoG)
- Second-order **zero-crossing** operator.  
- Detects sign changes in the Laplacian after Gaussian smoothing.  
- Sensitive to fine detail and noise.

📸 **Figure 3:** `Laplacian of Gaussian edges`

---

### 4️⃣ Otsu Automatic Thresholding
Otsu’s method selects an intensity threshold that **minimizes intra-class variance** between background and foreground.

| Step | Output |
|------|---------|
| Original grayscale | Reference image |
| Binary mask (Otsu) | Foreground vs background segmentation |

📸 **Figure 4:** `Original | Otsu binary mask`

---

### 5️⃣ Region Labeling and Visualization
Binary mask → connected-component labeling (`bwlabel`) → colored map (`label2rgb`).

📸 **Figure 5:** `Labeled regions: N`

---

## 💬 Reflections

**Q1. Which operator gives the thinnest, cleanest edges?**  
→ **Canny** — because it includes noise reduction, non-maximum suppression, and hysteresis, resulting in smooth continuous edges.

**Q2. Why does Canny outperform simple gradient filters?**  
→ It combines both **noise suppression** and **adaptive thresholding**, avoiding spurious responses and merging fragmented edges.

**Q3. How does Otsu relate to histogram-based thresholding?**  
→ Otsu’s method analyzes the **image histogram** and finds the **optimal threshold** that best separates pixel intensities into two distinct classes (foreground/background).

---

## 📈 Conclusions

- **Edges = high-frequency components** where intensity changes rapidly.  
- Gradient-based filters (Sobel, Prewitt) detect local changes but are noise-sensitive.  
- **Canny** provides the most accurate, noise-robust edges.  
- **LoG** detects zero-crossings but can over-segment textured areas.  
- **Otsu thresholding** automatically segments an image based on histogram analysis.  
