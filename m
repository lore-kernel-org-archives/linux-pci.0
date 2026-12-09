Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820160;
	b=Ap5RtdZuvoWDyaV3ShRD1kNL6Ru2xsvRmb2TF74aN3kuRIrbA4pNSkQ51g7kABUL8BFa
	 ODToJYzJT8SOYkdtBG5laEDcXQ2IUZqdUIzBL0p4dtJ2O6iOh7sRck0/0OX5RmVq1kx84
	 kYfZ1Qe77Q4OUH98lrhh+j0Brha2d9AYmak8O1e/5X07psjVrmSfJt5LugkFuBwNmMYGQ
	 dTy7b7ZjS9k3BaHNuaFGwV29pghp5E3oHpzt1aiL72sNLQHF1g3+ES1uheqMJZPQVSj6V
	 6OBE9heWWhJgoluWkG/X4tDeAmMN82YCkmiBMIfzPNlj/IdL98zKhV9mh6XeHZDI96g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820160;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=oP4ljmXdqQJW7uv17WJwN3qmxwNzYLPkbcPMjy036rc=;
	b=Gz3KbOlAvTS1hzIglK8Uq1oKKBICYhif7MEI2wm/gH6vJQUI2FQA/mX0FUTQlVEBti6X
	 8ojejpdvamVvuzF2iy6qEC0pcimICorrVSZzOdv2MuZ4aasmeClb/zKeSdL7MoncIEA+H
	 4g92MI59aOVKle41gpE23vFZY39Tt//g30J58wW0M1MF6OMVlMJ/OZSeXlT4m5YnHfTV9
	 JpsuJj3y4E8OW4rdExspEMvzH1xaIctcMP6z2U+ZelPsOOBU3x5g1PXPLXybdC9clrFjI
	 5o1wiK0UPeCp1hWDQyy+UTxIqt5oH5nD8dV8cPu3j+9klVZYDx+3mtg7jDvuMmrUT3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JY4mh3sN;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0D7606A32D;
	Wed,  9 Dec 2026 12:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JY4mh3sN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=oP
	4ljmXdqQJW7uv17WJwN3qmxwNzYLPkbcPMjy036rc=; b=JY4mh3sNmrLmSeq7UI
	FcWtZjRRcJ9XxIgMMzMkdXiiedc3Ab6bDaFull7pRfDRasXUAhZYzNRNdxnvqSRP
	NsIXv7cs3BgrbXVGrnfhy1g0ZZjZE0c5HpRgSLdU31TMNbT2HmuqLkqxqP/4xroW
	9PO7LbUobu4Pi9pFAwCZCGiBY=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnD_WdTBlrrJ3_Ng--.5771S2;
	Wed, 09 Dec 2026 20:42:07 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: bhelgaas@google.com,
	mani@kernel.org,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org
Cc: a-garg7@ti.com,
	robh@kernel.org,
	mpillai@cadence.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hans Zhang <18255117159@163.com>
Subject: [PATCH 0/2] PCI: cadence: Add ECAM support for HPA controllers
Date: Wed,  9 Dec 2026 20:41:38 +0800
Message-ID: <20261209124140.1766075-1-18255117159@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDnD_WdTBlrrJ3_Ng--.5771S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur1ktFWrAryrXrWxGw15Jwb_yoW8uFW7pa
	9rWF1SyFZ7JFWSka9rWa1rXFy5ZFZ3Ja1jkwsrtw1UAwn09ryUCr4293WrGF9rWryfJw1j
	vFn8Za4xCrsY9a7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUjhF7UUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7B9b-msZTJ+xngAA3Y

This series adds ECAM (Enhanced Configuration Access Mechanism) support to
the Cadence HPA (High Performance Architecture) PCIe host controller driver
and enables it for the CIX sky1 SoC.

The HPA driver currently programs outbound region 0 for a single-function
configuration access.  HPA controllers can instead run in SBSA mode, where
outbound region 0 routes the ECAM address window to the configuration space
of the whole downstream bus range.

  - Patch 1 adds cdns_pcie_hpa_create_region_for_ecam(), which programs the
    SBSA control register, the root port request ID, the primary/secondary/
    subordinate bus numbers and outbound region 0 for ECAM accesses, and
    uses it when the glue driver sets the ecam_supported flag.

  - Patch 2 makes the sky1 glue use a dedicated set of pci_ops for the root
    bus so that the root port's controller-internal Bridge Control and PCIe
    Link Control registers are redirected to the controller's register
    space, while downstream buses keep the generic ECAM ops via child_ops.

This ECAM support was deferred from the HPA series; the earlier review
feedback is addressed here:

  - The ECAM base address is handled as a 64-bit value using
    lower_32_bits()/upper_32_bits().

  - The ECAM window base is programmed with 1 MiB granularity (bits [31:20]
    of CPU_ADDR0) because each bus maps to a 1 MiB configuration space. The
    256 MiB alignment implied by the PCIe spec for a 256-bus range does not
    apply here since each controller is assigned a smaller bus range (48 or
    64 buses on sky1).  The PCIe-side region is sized to the full 256 MiB
    ECAM space (2^28) so that all 256 possible buses can be addressed.

Tested on a CIX sky1 based board: the three enabled root ports enumerate
correctly (two RTL8126 NICs and one NVMe SSD).

Hans Zhang (2):
  PCI: cadence: Add ECAM support for HPA controllers
  PCI: sky1: Split root port and downstream config access

 drivers/pci/controller/cadence/pci-sky1.c     | 33 ++++++-
 .../cadence/pcie-cadence-host-hpa.c           | 93 ++++++++++++++++++-
 2 files changed, 124 insertions(+), 2 deletions(-)


base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.43.0

