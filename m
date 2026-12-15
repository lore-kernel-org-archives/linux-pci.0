Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375647;
	b=4Ai6mWDOa73Ucf+QxuQ8d05J0dXRRb9kq35gxFjwBXK6SyoRqXmOS8OyzqsaPsnkVDod
	 2lgqVcy20f1eCDKPS/w+y8cU3OwVjDxqDWsH5o6NWLV4AE18MONUnUBPsLRpRUpelFaaQ
	 rHIJxY5bRHgB9xnzQjDarFLW2VgIJmjforRZkWR0oT/Tpykd9XRp8UveYo5QdYuA2Ce9J
	 ev3SR/S4tvubN3Os3gjHKqnr/nT5dJQ4vztmdi02eUMR6P8LHHTAQ9Yrm4j64wfF1lvb2
	 pOHxJFSOPlY9vAmIoGLysVmd8laMoDQXP7xrX690QWlI3eH/T49VP/IWJMmCGy1gD5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375647;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4lOubShrO8WbFVpO27vIYKUop98mK90amIvf6w4iXhg=;
	b=uS1nWU+A3+pzRfyiwO406SASRmyN5nEEHp++sMBG5iaWLC+/4UmLz9PAKITHCQ3zKvSm
	 F/t54eKm+4/ISIf8A8wg3d/suvprWcdwh7cXX2qj6e2bnIsf8ThRLUiwXGCbNu3dxhxx9
	 xLsq5yL6Irm8KdePkbkOWZlPY9B8OF+3mJRBxjTFxfy6ItFkeRsQNABAOz/DcY10uuVRo
	 Q5VfWyqk4nHbymysYhUc3KIC/oN8qaTbKVDOnn2ROTb86TiOCE6udm8iJ3Zucy2/cAnD1
	 7a1fU+Ii42ZJFbenax4vSAZhk5uPT9gXnR+XoYaNW05jd4Xlf5JcWin7ghuaO7mUB1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF29606A339
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 23:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF29606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso12749765e9.3
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 15:00:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375645; x=1797980445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lOubShrO8WbFVpO27vIYKUop98mK90amIvf6w4iXhg=;
        b=RlssGIhmQ+2L5bvQagtziiz2p90UQUbEXhfkaykt4pcSKrONsrTUJmK9ZIeypOfeg7
         i8s+uu5pX9TTmI80qzpFIldxRPw/mCaQgB0PSRPaHzO9Tl70nu1ycKTaQCGusgvpT96Y
         z210olmo+eJ3Auskxz44jHH04ZZn4Rm8J8RVK2FzLOAiuGJbtHdCV5oJ1J8/49Vv9ilA
         Jaj7pvtawPAD/rV9eu71Stv2KTtotv2jPDw1RBjURGwduP/MynBYIQfs0FR5LQwZJovw
         hJ18LmzkSyeX/k2Eulx8wzfTlE6XTedzkrIo57Si923VJF/+j/9Yj0SKdQkthdAs7Sqz
         IGng==
X-Forwarded-Encrypted: i=1; AL+hErFdz9OHK5lSgHeirXW+7o2ipdGfpjNQNRuEqR/gXZTwTE9G2e9/PywDT/o8SLOThrCw/Ndia4LL9B4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqTqr+1iuf40zh7c8ROwbr7pU7KnYlo0IIPiQ7nsw1MCf9CuBB
	oleP5qfBxYzkUnk2OOMYWVFBqA0E+xQhG5Vlqxs8V//xp8iODhpxhAX7
X-Gm-Gg: AZFdTZf1tR9WyHWMxF12y5uYSNMliYpsexKp/s5LB8ddI1mRA3dp4RjG+ruJooBjWKM
	lNB2bSiEtjBNVPF/5sbD7XxgwNhQR0GmP4iX0tXi8dpVOz2yC/vI2Yp60KZccPpkzNXrqwZzflm
	jSCzkFr4OE7Om12sDk11r+soaIgEyRRcjvPlJUjoqVx989OWbgMzvfHqi/A/bRyxt23e4KMEEZX
	hUPtCdXOq/wfHMYg3gEMreCZhhcHJNU6eXWYtV4TmnzChyb0OJ2QtdExKC0aFpW3Z7VWCP1gff+
	///ObC70FiMt7aip1V5R/A6qw2SWCFHkr8rIyugevbYJ7LdI57A6G+EyCWI8YJIGQtmhWsfTcFs
	YU89fRK+E6MtrufkopQWcN/3PtqNn/kY12zeyBHj45eX9Qk7W0tAWIw49LH7xdcFQ93gS9mXIFu
	jYMAX7b23zUbFaN/JUBzmM2ZZklIIhXKUWDFgpROD0CNEm5JbRBnA4m8kcQjqN0z0QoWHq7f1hn
	b9RxxF31RZqtepfRR1HPowHALpEhemkdAEhfP4W6d08My3YADU1cf3fHCuF46X4y5rJSVDljAAU
	8FPDbjNWv0DITyaYBp6bJipO+5Pe6qCrLf3rcuGVrVQoG8HpD/g9D1vYl0NWWyq8+tG9xalsGnF
	fwYcpi4jQeN7TdM+KZSNrEZ7r
X-Received: by 2002:a05:600c:c0c6:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bd92d06f8fmr11036925e9.6.1797375645361;
        Tue, 15 Dec 2026 15:00:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:44 -0800 (PST)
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
Subject: [PATCH 3/7] phy: amlogic: phy-meson-axg-pcie: add T7 support
Date: Tue, 15 Dec 2026 23:00:33 +0000
Message-ID: <20261215230037.460215-4-tanure@linux.com>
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

The driver always asks for an analog PHY, which T7 does not have, so it
cannot probe on T7. Treat the analog PHY as optional and match the T7
compatible.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/phy/amlogic/phy-meson-axg-pcie.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/amlogic/phy-meson-axg-pcie.c b/drivers/phy/amlogic/phy-meson-axg-pcie.c
index 63d2ffe2fee7..f880d7bd796f 100644
--- a/drivers/phy/amlogic/phy-meson-axg-pcie.c
+++ b/drivers/phy/amlogic/phy-meson-axg-pcie.c
@@ -148,7 +148,7 @@ static int phy_axg_pcie_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->reset))
 		return PTR_ERR(priv->reset);
 
-	priv->analog = devm_phy_get(dev, "analog");
+	priv->analog = devm_phy_optional_get(dev, "analog");
 	if (IS_ERR(priv->analog))
 		return PTR_ERR(priv->analog);
 
@@ -168,6 +168,9 @@ static const struct of_device_id phy_axg_pcie_of_match[] = {
 	{
 		.compatible = "amlogic,axg-pcie-phy",
 	},
+	{
+		.compatible = "amlogic,t7-pcie-phy",
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, phy_axg_pcie_of_match);
-- 
2.56.1

