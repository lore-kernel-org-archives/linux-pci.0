Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920737;
	b=xMEfZE0x54NHLw2kJdWsACeVN357gTBpFza43M8BAJmI6D6tPJTanaxj8AnK1YYc9oFE
	 OlA31hI8WDcQSu4045c5Ph/rGIXJiz/B0bGEJRYxspmCN9gg4YG0P484hBbiq2uTuUYXS
	 iU4FONZx4MLxiTjp4rS7RpnB3Zaxay0db6e3G4nPqiHUpbqHNqNHs8q9curA9ueTTGkBS
	 5A8W2RSn6yhphBAnuO2N5Iui+iL11/TxYLJ6Vn4oZLsbBSyiyXRjX3kqz6Rg7DgLkaeEP
	 YjnQmfjut2nCVRtwP5VlYRt86PVTJkEzTJH4vP1PAKqTjJvQV+07+HEZVmVxdgvLSiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920737;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=7EMrehf5LkjWcnJpDi6CzIoOguksEAV5+S2WP9lXC38=;
	b=k3Clra1g5uDh2CjDbixMXTsjPe2lS6eC3DYdI6s7ZTdlICIdiy1rPmSIeTgA2NN6/8ca
	 0zUUaKKOMWZTmc4sUDT8vPEVSE49MneRgxNSS5uhFaMHPw44K4dIHDSgb3Q4KBfJG4jly
	 bF8/8XKZ4g7GosBaVlHLxrLF/TD8U8x48gSRLXyLU/Tx924GnPdLCShyZa0e53pzJq2DV
	 CEmTiw4UAvfWE7Ptw8lIKnVzz8QBrnPAwLiNMlWGLc2b5OQPd/qSpTIl5CMTKeE8ZVGbR
	 4cd1WRQiOQT9clz2jNzwTx10BZsSrbEBqGK8vqliWBubs3UvLTlX7mnZQvaMN+/yhOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5pwCT0e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A27F606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 16:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5pwCT0e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353FC1F00936;
	Thu, 10 Dec 2026 16:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920737;
	bh=7EMrehf5LkjWcnJpDi6CzIoOguksEAV5+S2WP9lXC38=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i5pwCT0ed3ngxF/Zs7IqF/nhCICZDISofz9U1k+3N4pIu2Vf2/7Hnwvo2syh2WesG
	 RSYXA+hyXzlA11woI+puuxYzP/wMx+v1JdQvfXopUQQ8mg3pNaydTxv0jCG/9lMoYk
	 jg8A8s3CbIVYaUaRGArEfYIov9Zz4NDCIGTHYwGdr6U4+523ZLwo6V++1Qog9Wy3K1
	 rSFli6X4oQByKQwIPRIlcE20uQ0kJXBKRmVsH1Tco+7dkx/XiUiP2j1p5V2nzwEcTL
	 Vden8rw7wTo+4fjDq/qYqRb2PtIvK4aJgsaE4FcGPtP9LV1LhU5sRb7CkkLOt+FEFH
	 +vnTMYaIxF0YQ==
Date: Thu, 10 Dec 2026 22:08:48 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Christian Bruel <christian.bruel@foss.st.com>
Cc: lpieralisi@kernel.org, kwilczynski@kernel.org, robh@kernel.org, 
	bhelgaas@google.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	linux-pci@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, fabrice.gasnier@foss.st.com
Subject: Re: [PATCH] PCI: stm32: Skip polling L2 acks
Message-ID: <axrT4G2ffQl1v-lW@debian>
References: <20261208165239.962501-1-christian.bruel@foss.st.com>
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
In-Reply-To: <20261208165239.962501-1-christian.bruel@foss.st.com>

On Tue, Dec 08, 2026 at 05:52:39PM +0100, Christian Bruel wrote:
> STM32 PCIe does not support L2/L3 Ready, so the poll is not
> meaningful here. Thus set skip_l23_ready to skip polling the L2/L3 Acks.
> 

I applied this patch, but realised very late that the commit message is
misleading or incomplete.

What do you mean by 'STM32 PCIe not supporting L2/L3 Ready'? Controller
initiates the L2/L3 state transition by broadcasting PME_Turn_Off TLP to all the
downstream device and the device responds back with PME_To_Ack and then
PM_Enter_L23 DLLP indicating the entry into L2/L3 Ready state.

So the statement, 'STM32 PCIe not supporting L2/L3 Ready' is quite misleading as
it is the property of the device, not controller.

> Similar issue was addressed on imx6 platform:
> https://patch.msgid.link/20260114083300.3689672-2-hongxing.zhu@nxp.com
> 

On i.MX6, controller doesn't support querying the link status post PME_Turn_Off
broadcast and hence this flag is set to skip it. Is STM32 also has that
limitation?

- Mani

-- 
மணிவண்ணன் சதாசிவம்
