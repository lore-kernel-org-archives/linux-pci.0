Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439498;
	b=e+/N9kEIaMAxQd7oYL5ox0UYQG+w1xYXZmLKkPqJcZXWhJH2WapobZm/yPdg8fexqNLr
	 dawm+yAZ0OGCdii1UoEwBQAq+TzUPraCKppZE8Q9oZWluU/8GDL3nvuE8XX4mRKZf5ngj
	 ECRRfHuvZOC/8uTT72bRi7FTJiJ39KRoOuDm9TxCDA8y2MIkulcTb1fexiYMWogpoeQfh
	 5+T9JRCi+HpvNV3U3+8pdeymxrVwqC9rmGFRhwjUiHQ20sLaOddHT2kJmkisIi8OZCYy+
	 /WWllmeuCPlITbfQsOZldfJ3mBtMAjHZhBZh1gMKwb33J+lawkND3I8Okv0Niw1nB1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439498;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=bDVSZ5ih5/mKBCx+QVGuVarTzKCyWjEX2f912SsW5FY=;
	b=xP/PT8DgGCl8WERNPuzmBYqIUoD8Yu4YKKxui9KhBB3lroCHR4DJJhMNHc7Bk4FT38a8
	 gHBvME6j4ubWas/KMhXdjhfAErkHHvddHRRW3x6avOuxDPtZ/KRIMszC25i5cb2Y8Dtwe
	 y/iM2GBNa3WVRV2buMDjvpfUIlrhvbG9Q6XIEQbH/7JZNo7HOrEZgm8gLxYbSDmar+6xi
	 wy4ZagtqYSgDVw1pIqX+5sF5e9vmNcEZAZDZFToiQ1WtDwuVTGW9qUV1wc8CfnXwuGaiq
	 LKsVODs4x1sKiX73rsYUX98POms/wH7S85Nxu+6iOp5v2uOl3m8EbvusyaADdyxElzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ADP/fnOP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E01A606A31F;
	Mon, 28 Dec 2026 06:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADP/fnOP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1534D1F000D9;
	Mon, 28 Dec 2026 06:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798439497;
	bh=bDVSZ5ih5/mKBCx+QVGuVarTzKCyWjEX2f912SsW5FY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ADP/fnOPrnpdE/jMIi0muN1dHIkYPZ/1f4UbXSkxSI1Tlwdfqr4F+sQOrSh0B5Os3
	 bfKAH0Qi9h4JIZalqjtqfnr7/j4n+l2ttLtEMocpRiX6gDlcMrnzoZ2R2Pt9F/mICy
	 BmU1DD8I+MNBInknq+qCwCIdVlrUUxsCxiN5fYVLdasJo/+m1sy0dcooin59Fe4+Ij
	 JyO88PFeWwPqe637G5lwRHSy6In4tjnKhovWOWcYhAscKSHon0Sbkz/Wf13SGI596N
	 GdG0b4ADCJG8QeUHqyftSCQTLApmIqp9BcMZ+tA9Sbry7C2PGlkoPY67WpWfOQfbf/
	 sQ3jEVcpsD6yg==
Date: Mon, 28 Dec 2026 12:01:24 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Kai-Heng Feng <kaihengf@nvidia.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Bjorn Helgaas <bhelgaas@google.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Marek Vasut <marek.vasut+renesas@mailbox.org>, 
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Magnus Damm <magnus.damm@gmail.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, "H. Peter Anvin" <hpa@zytor.com>, Rob Herring <robh@kernel.org>, 
	Jon Mason <mason@myri.com>, Jesse Barnes <jbarnes@virtuousgeek.org>, 
	Benjamin Herrenschmidt <benh@kernel.crashing.org>, linux-doc@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, mochs@nvidia.com
Subject: Re: [PATCH v2 1/4] PCI: Honor hardware MRRS limits during
 performance tuning
Message-ID: <azIBG1WMZmoMe7YE@debian>
References: <20261222081254.35582-1-kaihengf@nvidia.com>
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
In-Reply-To: <20261222081254.35582-1-kaihengf@nvidia.com>

On Tue, Dec 22, 2026 at 04:12:51PM +0800, Kai-Heng Feng wrote:
> With pci=pcie_bus_perf, enumeration can program an MRRS above a
> controller limit before the enable fixup runs. A subsequent driver
> call to pcie_set_readrq() can also undo the fixup.
> 
> Record the existing Keystone, AM654 PG1, R-Car Gen4 and Xeon x2
> limits on the host bridge.

Sorry no. MRRS limit is a Root Port specific limitation, not Host Bridge. So
recording the limitation in 'pci_host_bridge' struct is wrong. It should
belong to 'pci_dev', since we do not have a Root Port specific structure.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
