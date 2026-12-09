Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819955;
	b=G9RGsrxRLzyyFnWJiXRsfzZgL9LS+BYNZKSc/mDXccwfUgBpGf2Fs73GFLekvUwobPsG
	 X73tBpeeBFycsm+GjgvMhHnjCPYc0tnI9iUQuEyLGx4JXebRb2+jA6gdLwoIBKaCo2vSf
	 ck5bgZ7AmrzWFTnAK5SRWR6h1G2dY2+fKQCUxFPqp1le9OL/Z0T4i/slvj/20UcUoLWeQ
	 wSAZuAGAE9XLZwXdnCCMyNYT3L0bkqeF4h0pgAL+wrqUuOdRe+N3V/dVCIgYZFmGekCRg
	 CECfjtuzoEdmlOTtgH+mhyanJZNmiH13E0+o6MwJ9ik1LyTCXP5KNrA4xPEBFyw6aRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819955;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=g0WD3Wg18GbtcDP1LASvbJvpngFfJSJQlppeRax50DE=;
	b=x6xE/m7y+ciHMOifbzZ1RdKOk7rn1Gd6kNC7ReU8QSHnaEke2lk5ko9PVXPnCp4m7qM/
	 M3DhzTg+Q9BQ5XUMC+latQK6EcfbfvzZS+YpJoaTt19VvPKulLVSANUIOz/Y72ocmBzNn
	 QzlwWTo90NbXB/9i2YQBfzbE1Bc66KlBXJEQZrZq3lpPNXoPdTQ769nvXAci5JD/0H7Hh
	 4KB08HmbfJbxVCdxhoCscXOZfKk1ZTKy1J5zyn6TmCHq9W5C+RiPlVeGXTPJeY4M5y+1F
	 EITKti5QaPd1vp94xw1geqJUtIMHfdJr2W9Yg/Tbd8IxEz4GbQ5b/3g/g+7ruaEZV+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZilW4bL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642C7606A330;
	Wed,  9 Dec 2026 12:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZilW4bL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F1FE1F00A04;
	Wed,  9 Dec 2026 12:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819955;
	bh=g0WD3Wg18GbtcDP1LASvbJvpngFfJSJQlppeRax50DE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LZilW4bLgkhWNS88tKaUW2QDoYK38CAtYcjQXhNYSUZ5NmxeiA5+ittTuq0gnhsnB
	 FBT9zLCRXJKtMndiKO6TnJl9GLk6H+KhxJVLG+hFCt/Gac1J3eltLaWknqEE124EW2
	 ueRkqq+l20GxZVEeAnHHFUn2WypMnl/9OYNWIre8+xx10p10CfkU+BUWxQ9BYH1Q8N
	 S9+UIoDOuFHkxVeiIVvOuOhbFGRtGIp2x16C6lvlrij+fHnpiJf7uu69GDbUkIVNT0
	 FATkk52kk9ruNAuWcK14r80vHKqrvACRQkSitFVzolOzwcemKyMI9VUlHPBQXhwB88
	 dtz5q4ZZ88E7w==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>, 
 zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
Cc: linux-pci@vger.kernel.org, Nishanth Menon <nm@ti.com>, 
 Santosh Shilimkar <ssantosh@kernel.org>, 
 Vignesh Raghavendra <vigneshr@ti.com>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261110100955.1046-1-zhaofeng2@cmss.chinamobile.com>
References: <20261110100955.1046-1-zhaofeng2@cmss.chinamobile.com>
Subject: Re: [PATCH 0/3] PCI: keystone: Fix device node leaks in syscon
 phandle parsing
Message-Id: <179681995200.612113.6031961719570038678.b4-ty@b4>
Date: Wed, 09 Dec 2026 18:09:12 +0530
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Tue, 10 Nov 2026 18:09:51 +0800, zhaofeng2 wrote:
> ks_pcie_init_id(), ks_pcie_set_mode() and ks_pcie_am654_set_mode()
> resolve the "ti,syscon-pcie-id" / "ti,syscon-pcie-mode" phandles with
> of_parse_phandle_with_fixed_args(), which takes a reference on the
> syscon device node, but none of them drops that reference after the
> register offset has been read from args.args[0], so the syscon node
> is leaked on every probe.
> 
> [...]

Applied, thanks!

[1/3] PCI: keystone: Fix device node leak in ks_pcie_init_id()
      commit: 2af531c835aedb57c1b238172f04d33ec9d69db1
[2/3] PCI: keystone: Fix device node leak in ks_pcie_set_mode()
      commit: 2af531c835aedb57c1b238172f04d33ec9d69db1
[3/3] PCI: keystone: Fix device node leak in ks_pcie_am654_set_mode()
      commit: 2af531c835aedb57c1b238172f04d33ec9d69db1

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


