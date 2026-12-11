Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023881;
	b=SvfiSYdym3oHUHysGhJ+QQWbxj1SEbpCAGB2TiP7gwEDPhYqEVr5gFbZ+CqjxlzqqXqg
	 o1CdINQv7j2HSHNQ8U3ew72gaaXM13A33w2drWmdZGSkSchvLqbHI0Zxbi7eFd2ZouDAm
	 cNkMlK+3gryI6R7vDrrIcsNXEwu5nNpdTzn1/82575jkwLuhTtA0R0ZQO507Nk4q6T5x5
	 09YQGFSgHkPLZw3/x4fp81TQ91aADpjhmOIOkdDuS4qifhSpWnvKs74yXOjm+egYyyqmB
	 6j92kusuaDQ46UyR7CjQMKdZeQfMw9uX+nVzuJyJkruqUxREFf6ZyyRqHSsDgUVCGIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023881;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=DXi4erJdrX6pV/+E97oe9lregRugVl73aJWLijGq16E=;
	b=d1cjqnsa9Ixg93HazpzNlGD0kVsaOV+AzJbGKltSR7aSvDaw6kFZHDP+aoRK1V8Ixb3c
	 fCRvq3slQxxsV84LMSZUqsEWQkL1hf2wkChd9CaRoON8ls6VDlNybb85QR0QLXvH25DwM
	 sP643/4PRNzjDJE731/kEhj4hBM74Zk3WBdmii+ETTMMEOV8E+/OUHtB5CDKV3YULb+/V
	 DvdEhG8XDnEnsm9hdt9eajzhDdnq5JFt1D7vhKB+i+SIFTnIPl4oUfW0N940zNGNbBxva
	 g37WNgFq37mwJlV2MdBkW0aPo5uDCHgvj2wZ3buKNvLpW7jQnPcFHtj5A0e1nNffwTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXrbmcXK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2679C606A31A;
	Fri, 11 Dec 2026 21:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXrbmcXK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87B201F01562;
	Fri, 11 Dec 2026 21:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023880;
	bh=DXi4erJdrX6pV/+E97oe9lregRugVl73aJWLijGq16E=;
	h=Date:From:To:Cc:Subject;
	b=SXrbmcXKvNUgdaiCgfV/ReK8fjbrP+6uIxraZKqGE597T9eBoBU00v9fDr3V1m7e6
	 34d7Uc+fRlA6yugFH/Zirtzkk6VQphE7+Pem3oWZ7nWIvuLm3xfBgs0+MMVkmiK28Y
	 6wWOLPp2fVHYoON+8/yKnfJvTM8A5PSk2BQXItB4gpPWZ3mj71I3zyHZk/T0C5EesI
	 9S8RK6Ii65+u2tM4st33jk517smSyPvFB4ocwmWi8L5o1ROJ1G/FtIRX6R2CTwURas
	 cCLTjVGum4SDugs0HgT42UXqvIDz5eOOKETw8+UfAtFUu01J94tB/W5N59Nx3/2T7y
	 h5YmFgTnqJX8A==
Date: Fri, 11 Dec 2026 15:17:59 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	James Le Cuirot <chewi@gentoo.org>,
	Wilfred Mallawa <wilfred.mallawa@wdc.com>,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [GIT PULL] PCI fixes for v7.4
Message-ID: <20261211211759.GA2069037@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git pci-v7.4-fixes-2

for you to fetch changes up to b788bedeca21f1566725849096fee77164c8db51:

  PCI/sysfs: Fix pci_write_legacy_io() lockdown checking (2026-12-09 14:52:08 -0600)

----------------------------------------------------------------

  - Clear stale dw-rockchip link down interrupt before unmasking it, which
    fixes an endless loop regression on Quartz64 Model B (RK3566) (Niklas
    Cassel)

  - Fix sysfs legacy I/O lockdown checking and access mode from
    mis-applied patch (Krzysztof Wilczyński)

----------------------------------------------------------------
Krzysztof Wilczyński (1):
      PCI/sysfs: Fix pci_write_legacy_io() lockdown checking

Niklas Cassel (1):
      PCI: dw-rockchip: Clear stale link down interrupt before unmasking it

 drivers/pci/controller/dwc/pcie-dw-rockchip.c | 24 +++++++++++++++++-------
 drivers/pci/pci-sysfs.c                       | 10 +++++-----
 2 files changed, 22 insertions(+), 12 deletions(-)
