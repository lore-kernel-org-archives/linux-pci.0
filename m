Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628269;
	b=G2MWSU7s1JMPIxxHiu29VJPzZZxqoDj+GDeePBFpOLL+78aNpY75Ex1PbdU2SqMwbLLj
	 5AesV2ltn454x/46PikURMV8YEryAk+9JAswqhjGm667bPjXeYgZMEOF5A6Wsw6eQY2AJ
	 acJ4DSld/e3lrHkdaW9Q09W/XvKrqUyCEmUxc+JAO/VO1CuEns7vl7FxbShN281JQ7gQN
	 IqdhZnpw5g1sGbi1YpkMr55Wl33QFKWAlM5MiKNVPRUQ9L4fMequLMKtGTTLzeqJlEHKY
	 F8tkTz91Hlx2isLI41h7aQLeJvzLhAgGikXFtlf+umn1jOrn6JDccE4+SO/mcrR4b5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628269;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=+VTrzbgCnfPWwNKHfbkO0JFbV8K0lH+pASfNjWllsTs=;
	b=SH0j0whB85Cp7VuXRRjxlBhZn25kRz8QaUrpUwu3Sp+nDiT+szo2tgCciPaD9wBGoBA9
	 4exjIXGTSR4pCl/ai+TG4RS/fKySS2ggRjyxBM/MFRW9A41R9511Ksk0hvf/EhZpe3uOl
	 E9/EH9fOvIJ4KwLp+9re3sEMakfOFmbepxoTOCyxHIt5KQ9Mz6CXLm6rkRPE31ejM+wju
	 EsAtb8CCbPRBQ6UAp+ZpXWbG5QIHkyCr67tCcWBLLRVSIM0usbTtueGUKYhsfQZEjirE4
	 7BuRcT6afpwYQwOtlMwZcydqPB+KRszOnFuP7O2bWgoHsWYy+8g0UPN0oUd1hjQ6i5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phytium.com.cn;
	spf=pass smtp.mailfrom=phytium.com.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74A07606A31F;
	Wed, 30 Dec 2026 10:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A07606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phytium.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phytium.com.cn
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
	by hzbj-icmmx-7 (Coremail) with UTF8SMTP id AQAAfwD3_1en4zRrwL4BAA--.2716S2;
	Wed, 30 Dec 2026 18:57:43 +0800 (CST)
Received: from localhost.localdomain (unknown [218.76.62.144])
	by mail (Coremail) with SMTP id AQAAf8DwS3Km4zRrDwYQAQ--.50S2;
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
Subject: [PATCH 0/3] Allow reusing PCI domain numbers in DT
Date: Wed, 30 Dec 2026 18:57:39 +0800
Message-Id: <cover.1798627369.git.cuichao1753@phytium.com.cn>
X-Mailer: git-send-email 2.33.0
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
X-CM-TRANSID:AQAAf8DwS3Km4zRrDwYQAQ--.50S2
X-CM-SenderInfo: pfxlux1drrlkut6sx5pwlxzhxfrphubq/1tbiAQAFAGs0CkoFAAAAse
Authentication-Results: hzbj-icmmx-7; spf=neutral smtp.mail=cuichao175
	3@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvdXoWrtrW8ZFWkZr4kGrWfKr1fXrb_yoW3Wwb_Z3
	WrZa4DZFWUAF13JFyxtr4xCa45u39xWFyqgFZYqayvkay7urykG3s7ur9xX3WxCF4fCrZ8
	C3s7XrWkWw15ujkaLaAFLSUrUUUU1b8apTn2vfkv8UJUUUU8wcxFpf9Il3svdxBIdaVrnU
	Uv73VFW2AGmfu7jjvjm3AaLaJ3UjIYCTnIWjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUU
	UUUU=

This series allows multiple PCIe host bridges to reuse the same software
domain number in Device Tree (DT), provided their resources are disjoint.
Allow PCI domain reuse only for host bridges matched by a vendor-specific
compatible whose DT resources are guaranteed to be disjoint.

Cui Chao (3):
  dt-bindings: vendor-prefixes: Add Phytium
  dt-bindings: PCI: Add Phytium PS PCIe ECAM compatible
  PCI: ecam: Allow reusing PCI domains for Phytium host bridges

 .../bindings/pci/host-generic-pci.yaml        | 24 ++++++++++++++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 ++
 drivers/pci/controller/pci-host-generic.c     |  3 ++
 drivers/pci/ecam.c                            | 32 +++++++++++++++++++
 include/linux/pci-ecam.h                      |  3 ++
 5 files changed, 64 insertions(+)

-- 
2.33.0

