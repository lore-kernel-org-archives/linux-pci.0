Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375646;
	b=0s3n0xsHJqQrjoz4JQiCcRfLkvwoS4MtXLBD10v9pPOXR2oaMYf74znqVBjEOQEIKeve
	 tt5JDTTPZqBefcQVyT56rd8mSV6Bqt29YnVPczcQzPRXoilLnkXX/70nn3pthP3YdnxIR
	 a0jDLG97aB0B4l+yQ2L+ipXOV6TwhJhzFgwi/H+yI29AIW8wj0Zbl6t7W4yNYmtengElg
	 I5JUD0APmrFj5ftMQQ4mqNBJDyYAbRBh9R4SEmDV9PVYw/S8zpECS2qZKLdNYpM2KNtR+
	 6IFl58eiT/h+9z6TZxu9GDruGd7y2TNuqh8f5iRaun1grVts+Zo1Ss2PHhbiNNuFlTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375646;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4Q9EH1yqI1RD/QeiQhYJT5x1MxBpUE0lb5m3aOiGK9o=;
	b=ju/5SUH/dJZ2qQvNPbfW2wUL4QXJyUZ3HLCwOfw8qmvBYIkZWE/avr+A6Q04mTEwGkAp
	 nVoisQbpjTCsRV/y92ORx8BPrFUerncGDWV6iWqxfb/XZQmLr1UyVym5HfrFynh0H1Fwg
	 2C9ANMMJIwXRuG3sP3LWCgbEu5T4kCoe9wyFHRgpTBGmKgdz7ckjNQXCKCG7C5C6lOttZ
	 Em6P0kCrX/wHsXyiQ/EmGGAFD9XEQIiq8cYLQ0nUB5FrM88Ib6iZms3h6dV6GAXs4uE4r
	 szHuyzKbNa+mfKWpWtx4+ECdNd50cYj/Y0Y+hny0J9xhy+Sx609fDlekHI4NTEsrpUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB0D606A331
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 23:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB0D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so11988955e9.2
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 15:00:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375644; x=1797980444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Q9EH1yqI1RD/QeiQhYJT5x1MxBpUE0lb5m3aOiGK9o=;
        b=d6ZFH/D+3ylbUtBhvYj+Y7qUyVFMYUs5E7qv8IL1Hy+QDO9PW6OXI4tF+wdhgduYLf
         RnsA29FB9BWICuEwbOp816n+guOsJXRukLWFt4I2pM6Ne+qSERjLeSyEPlvIIX22YGcE
         Q5chNv8dEJ/am2oSHaqm0cbW4FPRi6spgZvkckvSxTXD68EzZIgXsCxk4ghi9yKqC3qw
         XGGrO6spDOufmnlbWENbVx5LqJ+R0VRVrX04jafoepLoWL7fBrCUK7o+YJhQ93TLEmIh
         VktDHaVD5X5uiu/1zn3lR+0ABYcIB8hkZwLFcZueTWqVnMsV2rJFoxm75lCthY8XsigF
         c7pg==
X-Forwarded-Encrypted: i=1; AL+hErHuW/+0jgQS12XEvNPy2zo7kS0qbr0qxoQFcMw9jglN1UnHDHxJYWzzWOGZm7oqMt2fHaiqzNwdmjw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCtkms+n7dUGYVqqpn788Gix564ePxSMxt9yC6Xlp7/ZWxZJoE
	v+CY1CkacgbrtorIBULqAdZ8mlDvphMoEMuiz2pQTDaGI1AxhN2ii1sS
X-Gm-Gg: AZFdTZef6e7xR3mFuLuTUNE8X1gckA6JfdVRg0H31Wwurc6dHe5cDk3KcbY3ZWScXtu
	P7RbDbCXOZ0ZYTrLJS+yPFq1dQ3CVi2faBEXifdsXOaV+B8JwxoDKxvCcXSbSqtB544tgzRddaY
	AjfGtNY9pYtT2FUFz+B/vcJw2Pd95/LemBpl5z9qIqOo0AHT2RRIwA714uEvO+DFpXv05YXAzp/
	La99izv32WSPLIeabe2lzOTU0SyuK1iB5DHiPQ7lheiNfLC1PJpe7cci30xjJIjb3eg4YFqo28+
	rnSd0HjJFfKY7VPrSE/yq36FaHZ1mJNKgrsp87NzYQVE4EujGtErjUrBa3JJm5yKN+IZ/5pWlAY
	vgId9rIAY+9egjKe1DmYufbO+I5HRu+w/MuWk7ImST/TOky47A9ogWLlV8jBk4+URu6fJGwbK5a
	RQqFj/1w+vfoH14UB+uWXLMaYOn6JPYDkewigVRFeG+GkQCGf8wDsEVFpSB31FlAK+XFDIyAYj5
	iQ4mKCNxWIrhVXOIVuVTmteTg6aqxdwI19v8kX0IechJHtaIKU5EhuAiGA0hGfowU1OH6p9CWwt
	NhE8wKvi/gKdZ8AV/i6G+Uiu1puQSeQN9mjZ8Cw4bwgumDlFvvpFcto5S6a6e/pvIeKYguSZd5K
	ksBh3zkZPJN/eVkO3liqDUPSZzC6aAUhNHz/p/R1XGGnrTQ==
X-Received: by 2002:a05:600d:3:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bd936b9fcbmr6082225e9.22.1797375644322;
        Tue, 15 Dec 2026 15:00:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:43 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 2/7] dt-bindings: phy: amlogic,meson-axg-pcie: add T7
Date: Tue, 15 Dec 2026 23:00:32 +0000
Message-ID: <20261215230037.460215-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The T7 PCIe PHY has the same registers as the AXG one, but T7 has no
separate analog PHY in front of it, so it has nothing to put in phys.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,meson-axg-pcie.yaml  | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
index 40fbf8ac3271..5a06b8fa8c15 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
@@ -11,7 +11,9 @@ maintainers:
 
 properties:
   compatible:
-    const: amlogic,axg-pcie-phy
+    enum:
+      - amlogic,axg-pcie-phy
+      - amlogic,t7-pcie-phy
 
   reg:
     maxItems: 1
@@ -31,11 +33,24 @@ properties:
 required:
   - compatible
   - reg
-  - phys
-  - phy-names
   - resets
   - "#phy-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,axg-pcie-phy
+    then:
+      required:
+        - phys
+        - phy-names
+    else:
+      properties:
+        phys: false
+        phy-names: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

