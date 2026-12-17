Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535500;
	b=AnOgfBTYLjhjBI3tR64gXoFeOpAmiqynulLF9E66Yzmu8AClrZucqa+JXLLHO6akFWe1
	 eslmA8utENn0vAUDROxZFaDw9dALpv5u+lE9WqmEuZ/UZ25nGniKqZkdzVKT4NRhWU9uv
	 J/Vo9cvyOtPlrAJL84Lii6l42uVDNB9T7ZOBWXSzZPNhQQ5UawWDzcVs6+O5GGvXAVM7V
	 0HZcoPc1M91rSKVLvT9eR8KxfFSwhL4oIynld+JTNGl+g4XRhus4daEq3QDtIVFfJtQ/t
	 ibNFY/1xcBrmUSxk9x/GEnazbWXEDjcJH12vk9ttchY7ywbYWhgcEL6iSY9vzSRAt/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535500;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=WeZCJK7qaAtawISavLm2AT0/5wsVyXxeAb8RQjz7czY=;
	b=wLBHgz1gkP7P3Zw2dQZJt+fXBa5cBC1v8SSmha1y5BHK3gslTz+8p/Ly4so2M6588f8J
	 RmGAQfMrXGCajZvR6Hil7bKHoJO5XqB2ZMrywTJCqDfgeywxZrBWRiAl4QBp+YiM76wOx
	 LZzLK+Rjt4EIczOrF0+4fV6UmQIUhzKXLyAFN9dAzHCc8C0tGcoP5mJqn+kJDjmJzjJnz
	 +FOBOoJ607WF72b87bK/IHwSzLuCco2AotyrFWbevJD7ClFAVILUnGhEvmwoLKcPjCZHl
	 CrOfBtHbWz2QoKXsvtlWdwZe7S5KqFjvztNs1VFjuqj4a7f7m0KXHFFPxp0MN3MoFRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXfg6TAY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8C7606A31D;
	Thu, 17 Dec 2026 19:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXfg6TAY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 964CC1F000D9;
	Thu, 17 Dec 2026 19:24:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535499;
	bh=WeZCJK7qaAtawISavLm2AT0/5wsVyXxeAb8RQjz7czY=;
	h=Date:From:To:Cc:Subject;
	b=nXfg6TAYDkyJF+Y2n6xCFCxf6hh+cym1tHfXQ7vfLgdPcBt0sG3QEZRCw6+3aSTgt
	 7ezLH9iVsckf/icUd5XVIFXGINBt9V1SytIgKpZSi6vRx8JCL47q2X8LSnfxa5JhZ7
	 s7/5gHz7c7YBbWXedJPXigPkpA3m5QVgnr19OrcEu4bd+8PO8S2jkapLj7Zi1fZXB3
	 DL3qej2VTh5gnTC+LLVwV8XiTWHD95ulsieIiEdhioXDn9saRVK42PEyRIiriabahR
	 lwFg3fJ/1C1IUlL9iz5kJoc4+FfUOYklksq0itM3GASvKeX7nE74ylafJ/Kmq5yujA
	 CaoUz/wg1o6fQ==
Date: Thu, 17 Dec 2026 13:24:58 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Ja Mozart <zhangtao.ma@rock-chips.com>,
	Hans Zhang <18255117159@163.com>,
	Wenbin Yao <wenbin.yao@oss.qualcomm.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>
Subject: [GIT PULL] PCI fixes for v7.4
Message-ID: <20261217192458.GA2769090@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git tags/pci-v7.4-fixes-3

for you to fetch changes up to a51a9aa8c9a7a1305daec97bbb62604de4f7cbdf:

  dt-bindings: PCI: rcar-gen4-pci-host: Fix R-Car X5H PCIe4 interrupt-names (2026-12-14 11:29:51 -0600)

----------------------------------------------------------------

  - Fix a partially initialized offset that caused an oops when later used
    as a DBI register offset while removing an Extended Capability (Ja
    Mozart)

  - Correct the 'interrupt-names' in the new R-Car X5H PCIe4 DT binding
    (Marek Vasut)

----------------------------------------------------------------
Ja Mozart (1):
      PCI: dwc: Fix uninitialized pre_pos in dw_pcie_remove_ext_capability()

Marek Vasut (1):
      dt-bindings: PCI: rcar-gen4-pci-host: Fix R-Car X5H PCIe4 interrupt-names

 .../devicetree/bindings/pci/rcar-gen4-pci-host.yaml  | 20 +++++++++++++++-----
 drivers/pci/controller/dwc/pcie-designware.c         |  3 ++-
 2 files changed, 17 insertions(+), 6 deletions(-)
