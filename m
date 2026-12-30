Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628269;
	b=Q3lZQ/PtZjkRZKHtWevzqkhH42FUFxGPYCAjs5nRbZgTZN4TCkJ4GIdEWlpTvcCpTqQB
	 lqbEEvF+XKeflGtY4sD/e9m1gW87AbBWrVIf+InijmQ4fZFlEfJNwd4qNV175UEd0Dn57
	 oZv786PElTzGBhmDQYE/wU/88TQii8TwNqRpd1+fQ0G/NMF47bUjz0y1zabciVeEYx6Bj
	 flk4/LLywvGuPjO7H6WHVgJ6W2+3GJl9FB5+oGNzlr/0Lz2R/XtidZOOdV7geqlEN5ysL
	 8zsqB5XKODg3cSlepnzm7XLsEYese/at4YxRxENK+RV4CmTIC89CyjCIsj0C/wrOHZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628269;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=kTcYwEnZFJXGQ0uwZFeCVv+HH84vnY7uNL4SuDg+8qE=;
	b=mPXW+Pl4wn9L0ygm/ggFR4LEy5QXktxDwRG/RK37oOqAgelxZTZRQsLgpM8lkF2blsIP
	 z3w1F6nBnJb1P92xRwxqqGNpqLy5nAikbRANXAZW6uj+tbE9obbbIWxbsphIfymSbmomr
	 BncBTlVc15nyClPrjFG35bBo6Uqi9YcYAtLIVOhSyYgCwsIQpLLuHPVLdhQVwjVI+vlV2
	 w8Tt2Op9URvaIAlV4LFdweiND3iICtl4mmWredeyBwT3hKoaaP1gHLS7quTGa3PQ72GYF
	 DZ/OzGpk6NRaz/eIZjgSIPcTRzV5rOIKS8D1bKpX267Xvz3PAEx8GLG6uBnL7AxrsfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phytium.com.cn;
	spf=pass smtp.mailfrom=phytium.com.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B0E8606A682;
	Wed, 30 Dec 2026 10:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0E8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phytium.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phytium.com.cn
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
	by hzbj-icmmx-6 (Coremail) with UTF8SMTP id AQAAfwAHtb2p4zRrlEcAAA--.369S2;
	Wed, 30 Dec 2026 18:57:45 +0800 (CST)
Received: from localhost.localdomain (unknown [218.76.62.144])
	by mail (Coremail) with SMTP id AQAAf8DwS3Km4zRrDwYQAQ--.50S4;
	Wed, 30 Dec 2026 18:57:44 +0800 (CST)
From: Cui Chao <cuichao1753@phytium.com.cn>
To: Will Deacon <will@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Wang Yinfeng <wangyinfeng@phytium.com.cn>
Subject: [PATCH 2/3] dt-bindings: PCI: Add Phytium PS PCIe ECAM compatible
Date: Wed, 30 Dec 2026 18:57:41 +0800
Message-Id: <3172c83cf30478b9a79a879129765906d4105f3f.1798627369.git.cuichao1753@phytium.com.cn>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <cover.1798627369.git.cuichao1753@phytium.com.cn>
References: <cover.1798627369.git.cuichao1753@phytium.com.cn>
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
X-CM-TRANSID:AQAAf8DwS3Km4zRrDwYQAQ--.50S4
X-CM-SenderInfo: pfxlux1drrlkut6sx5pwlxzhxfrphubq/1tbiAQAFAGs0CkoFAAACsc
Authentication-Results: hzbj-icmmx-6; spf=neutral smtp.mail=cuichao175
	3@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoW7WFWDtw18GF4ftFWxXrWrXwb_yoW8ury3pa
	9I9F9Iqr4FqF1xJ3yfZa48ua45XFykJF45JrWIqrnIqanY9ayqgrsI9rs8uFyrJr48XFW5
	KF4Du3s5Gr47ZFJanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
	DUYxn0WfASr-VFAU7a7-sFnT9fnUUIcSsGvfJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUU
	UUUUU

The Phytium PS PCIe host bridge uses ECAM for configuration space access,
so the configuration access logic can reuse "pci-host-ecam-generic".
However, multiple Phytium PS PCIe host bridges may need to use the
same software PCI domain number.
As long as the bus-range, ECAM, I/O, and memory windows of each host
bridge do not overlap, multiple host bridges sharing a domain can still
guarantee that (domain, bus) and the BDF of all devices are globally
unique. Add "phytium,ps-pcie-ecam" to the DT binding, with
"pci-host-ecam-generic" as fallback.

Signed-off-by: Cui Chao <cuichao1753@phytium.com.cn>
---
 .../bindings/pci/host-generic-pci.yaml        | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/host-generic-pci.yaml b/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
index 420d551e9af9..30211d37b863 100644
--- a/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
+++ b/Documentation/devicetree/bindings/pci/host-generic-pci.yaml
@@ -38,6 +38,15 @@ properties:
     description: Depends on the layout of configuration space (CAM vs ECAM
       respectively). May also have more specific compatibles.
     oneOf:
+      - description: |
+          Phytium PS PCIe host controller with firmware-initialized
+          ECAM configuration space.
+
+          Multiple PS host bridges may share a PCI domain when their
+          bus, ECAM, I/O and memory ranges are disjoint.
+        items:
+          - const: phytium,ps-pcie-ecam
+          - const: pci-host-ecam-generic
       - description:
           PCIe host controller in Arm Juno based on PLDA XpressRICH3-AXI IP
         items:
@@ -121,6 +130,21 @@ required:
 
 allOf:
   - $ref: /schemas/pci/pci-host-bridge.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: phytium,ps-pcie-ecam
+    then:
+      required:
+        - linux,pci-domain
+        - bus-range
+      properties:
+        linux,pci-domain:
+          description:
+            The fixed PCI domain for this host bridge. Multiple PS host
+            bridges may use the same value if their bus ranges do not overlap.
+
   - if:
       properties:
         compatible:
-- 
2.33.0

