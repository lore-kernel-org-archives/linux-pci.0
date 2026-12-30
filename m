Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628269;
	b=Elj5UtIiVK/OOz4krWK4Nb9WqffhnbpRLixI0byQrHMkwO0q2xJTKNVBWNH8i/Hy3hHm
	 jT5FpwyoI+8m26cozS7lPwIbUXXZWGF74TsmrpxW67KZqfg/LZvvpVI3g4TMxvgeOLdqU
	 rL/OHyrPNMvIJjxju+gPHjZ2HMK278M4rFPR/7UtgNblIY0Ce9wMNNDsX7F/NLiHz9rhY
	 4ykBjsYW1wbqwe41cx8M3J9sIMvqQaRhBNqg0MlRk454yuMFavGMaO0TwmRdWmr9EPN8s
	 IYHesPSDPysab8mVgheRXt77xARk14CCvLiVs6ygvnpPMK0jp+k+5x+kN1iVYs5m5wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628269;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=wNpa2QlHykP91myB2YW/6T/kkJK7dt2CHIUmUlRkjL4=;
	b=TWz8c8pRTsTUYol1bsHOABsBS4flU1ncAN8s2yo0EwxAz17CuKY5eobc6l0c/cvKz6Du
	 fm63nPdIC5ZC7aEapHtmdfMyAMjptTyMxYrxq9J3sFxpWPhrhPYCFxA9VbOr3SKEZ22TM
	 H2y2q7Ad50OqV4BoZJY+9XMQKEoNg819+DkWqGhAFn08K/p++JAFPBHDoq3bjsasNR+b5
	 w8fVsEe8EaMR3ZvuOQv63x906CtCX9m0EvTkX1MTdT2HHSQjogXgHNQXLsIrQtZ3u0jX+
	 jL8IOyPFSL6wq6VI20BE3hcOtbtTYs7rBP6C8TCzXiR94kjYnRMNd2kTuP0c0eD3SXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phytium.com.cn;
	spf=pass smtp.mailfrom=phytium.com.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97643606A335;
	Wed, 30 Dec 2026 10:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97643606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phytium.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phytium.com.cn
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
	by hzbj-icmmx-7 (Coremail) with UTF8SMTP id AQAAfwC3H7qo4zRryr4BAA--.2661S2;
	Wed, 30 Dec 2026 18:57:44 +0800 (CST)
Received: from localhost.localdomain (unknown [218.76.62.144])
	by mail (Coremail) with SMTP id AQAAf8DwS3Km4zRrDwYQAQ--.50S3;
	Wed, 30 Dec 2026 18:57:43 +0800 (CST)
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
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Phytium
Date: Wed, 30 Dec 2026 18:57:40 +0800
Message-Id: <a04b8b2e3af9e31938e092936472d2bc49fed11f.1798627369.git.cuichao1753@phytium.com.cn>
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
X-CM-TRANSID:AQAAf8DwS3Km4zRrDwYQAQ--.50S3
X-CM-SenderInfo: pfxlux1drrlkut6sx5pwlxzhxfrphubq/1tbiAQAFAGs0CkoFAAABsf
Authentication-Results: hzbj-icmmx-7; spf=neutral smtp.mail=cuichao175
	3@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvdXoW7JF4xCF43Wr47Xw1kWFykZrb_yoW3urXEvF
	4xA3Z8ur45tF4Fqr4qya1xG345A3W3Cryku3W5tayqkFy7u39xGas7t3yFyw1xua17uF1f
	AFZ3WrZrXr17GjkaLaAFLSUrUUUUbb8apTn2vfkv8UJUUUU8wcxFpf9Il3svdxBIdaVrnU
	Uv73VFW2AGmfu7jjvjm3AaLaJ3UjIYCTnIWjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUU
	UUUU=

Add the vendor prefix for Phytium Technology Co., Ltd.

Signed-off-by: Cui Chao <cuichao1753@phytium.com.cn>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..6c84d3c12ee4 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1355,6 +1355,8 @@ patternProperties:
     description: Phontech
   "^phytec,.*":
     description: PHYTEC Messtechnik GmbH
+  "^phytium,.*":
+    description: Phytium Technology Co., Ltd.
   "^picochip,.*":
     description: Picochip Ltd
   "^pine64,.*":
-- 
2.33.0

