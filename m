Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375648;
	b=sVXCVfXNOwCFa7bADi/MHm4yM2h9uL7wE8YEPXA7wtmyubIRcdeyuNa1x4lXImSrKFKO
	 KwhofnEsZIrMLHktwMBdcm4rkW1rjS+qo1YMm712pKXqz/GXSoxr1NMOQgpOr6YrXyUcv
	 qqvQFvkgplTeZwo1OTU6SDTtSJTTmtCSX6hl5Ta/qAv1ER6uaGXfRwhtv5yW0NuIqArKC
	 tvVHVKfpeOwj+IIa2SA0PvWtb2frHAGMl3TESOJNxyEYRbwV9oHoZEgqE7O7sVdCDWaKl
	 qZXkGrAsGb/7YAiBbX43jt54OR0Lkzl/mQP0YGORL8A0yXgQ2RM1+dOxwMdITa2JAtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375648;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M7lyGFl8L2I5Nlzw0vBZoi0BKSD/7fxqP1R48aifxwU=;
	b=iNC7+6EFbVedRpsXAq4bNPjptQa7DrLbxG8qbcYh2vA9CrEavj9jtySPiJ/NCtd5ze2n
	 f74G/5MfrDUulf4FAr/3kk6CFEpnoA+LXax2qfbio1LBSo/gt0MJlYJfKHf3vHZ3KWOSW
	 OKOjnKz5LW954AGiL2yAfnZUdQkE3Xqzck6Ik8mvckUEdPJlROtSaJSklOGWVIRX/sG4g
	 uoATLXRvmaPaq+y/SY5Zttzp5WkwAsaoGy+kO+P1aGoAV6/amNCgYmPpP3EGUg5pZ08Yk
	 Nz7G12+dFxDhqesqrsY91toZkNGdALRihLRAK6+nH77btrQsqmU61EfyS/Nf5YBEkVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B422606A339
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 23:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B422606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so11989165e9.2
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 15:00:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375646; x=1797980446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7lyGFl8L2I5Nlzw0vBZoi0BKSD/7fxqP1R48aifxwU=;
        b=xEG7WJUkIyQyxpBvFDo7AiSp6tvhR05K3KxKssIkdRxIv3LFepproygh5HyZjS8qmu
         ifdxxG1WEAyjEWzePaC3HGvWVMJ5SnHpe1pteq9k9PO+2Ib7Jj1eQGMQes3QUxccZvDZ
         +e+NCLnc106Qp/eDLDFcu813fGGn9CqCJ0V1noIzwGsq3FlxpLBhS+q5sA1VcTLxdx+M
         ywK74r47nIOMNhbcjSW4a/wm1HQLMqfdGmfc1KObKlt6uR4ErD6JJJXg5XpvoksVxaLa
         FZJMnkQh2G/1vb4RkWczSZFz4lWZPuXz34I9/1QeQpnBqImkeWzuBfMsimdwqEPdOzNV
         jELQ==
X-Forwarded-Encrypted: i=1; AL+hErEeF/Tu13gtkw6T03ywE259P3N8QnMRXOUVwo0gaEohoWZQMVo0AQ1QPFvOTPH0HCjNoWrwKxB7A+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOoBgjBXnthzlCj0fqFm/RpyyV6oKHZJjPUWs+AE0Mm2fuNwQ+
	upyqOqv3V2EcMa/CjlGMwmA/WTtOpsJ5vRjXMrBA9a7MXJ2CB7wlIcVd
X-Gm-Gg: AZFdTZeh9j8/n3GTH/wjiO9+By1bvLxZIaFfIrRe69+u9DqT4WINSSzMed+kQIesQw/
	Ageiari4n8FbiXzYt2Mwi2SmfzKHPbJwH2kzNU71XaiHo5RbxzHMZB/7LNd5cThjCh3ZMe2NQGV
	T7IJkvqwtWUVzOeJreGINjXTPvc+2R5+UoVsgh/GR9s3y9jeONRwEftVSDq8KmZljDacj8DqtRx
	jK/dXpyxSnO1BjZgUpMR0sLgCMDtLnfp6audaT49yDDVPog11GVVYKsQAAtkB2cjtNtahX8vVak
	846pvZhAN75rFtcacmzPyfDJOKwBpYm22VSe+Gy6CryDUhSVXjtYMWn3MQC8M/HnYZn1U8lWuBx
	a4uu9x9vt9/uHcRtc+/lL95kcQmeG30jPHvjinXptjr1HZIoZGia2EiYhz3Z8X2bzBWg9tkDntl
	Hik1HfQuO7svK1OaQEabt0PmUBPg6uoWyXN+66C/G5W83VK4+A3sueiBsmUkxgbqXUMqN4smaEM
	hhrhmC42v3NbnSbHC95nQtfRSuUH8d8VZ1gCknj36wI9dusOhmDx3KkcVpAeMx+HMHiiOK6OjIE
	336WZm1HKaJ+Pi5rtfpLNl1sAr00VL6qJr4tNGhTo/D8h22Nsv67YROZ66WjyoXsyi3JZd3XprB
	uaSGoWPuMnVPJwMdr63UfFr5lqQ==
X-Received: by 2002:a05:600c:3496:b0:4bd:8c0a:316c with SMTP id 5b1f17b1804b1-4bd936aa38cmr7370055e9.7.1797375646306;
        Tue, 15 Dec 2026 15:00:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:45 -0800 (PST)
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
Subject: [PATCH 4/7] dt-bindings: PCI: amlogic,axg-pcie: add T7
Date: Tue, 15 Dec 2026 23:00:34 +0000
Message-ID: <20261215230037.460215-5-tanure@linux.com>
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

On T7 the memory controller blocks DMA from the PCIe controller,
except into one region that the secure firmware opens for it. All
device DMA must be bounced through that region, so a T7 node needs a
restricted DMA pool in memory-region.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/pci/amlogic,axg-pcie.yaml        | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
index d67cb7a850a3..7565371cb83d 100644
--- a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
+++ b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
@@ -15,6 +15,17 @@ description:
 allOf:
   - $ref: /schemas/pci/pci-host-bridge.yaml#
   - $ref: /schemas/pci/snps,dw-pcie-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-pcie
+    then:
+      required:
+        - memory-region
+    else:
+      properties:
+        memory-region: false
 
 # We need a select here so we don't match all nodes with 'snps,dw-pcie'
 select:
@@ -24,6 +35,7 @@ select:
         enum:
           - amlogic,axg-pcie
           - amlogic,g12a-pcie
+          - amlogic,t7-pcie
   required:
     - compatible
 
@@ -33,6 +45,7 @@ properties:
       - enum:
           - amlogic,axg-pcie
           - amlogic,g12a-pcie
+          - amlogic,t7-pcie
       - const: snps,dw-pcie
 
   reg:
@@ -84,6 +97,12 @@ properties:
   power-domains:
     maxItems: 1
 
+  memory-region:
+    maxItems: 1
+    description:
+      restricted-dma-pool region that all device DMA is bounced through. The
+      memory controller blocks PCIe DMA everywhere else.
+
 required:
   - compatible
   - reg
-- 
2.56.1

