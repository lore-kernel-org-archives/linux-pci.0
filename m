Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925122;
	b=kJ/X8BG4tlzB4R144WHSJOQ78J8Jy/KgjsbY2ujHuxqPRBp3ZG+9vBkuSq6FrmZrdio5
	 GILBTKgDOhxFw11dA9gg/9NnY/j5qJvsohs5DHuzGaCaOESDhqfX8Dhy9drr3pTUlpgMv
	 0sfgB+SunRmc3Et9a7Z8ntIZeRLcftmpRCaOR+WjifS6ImNpdnlfdHGZtfBQ8twyhPwdJ
	 Q9b/np7mqYiQ6sgZp3XIwoOyZLoX7ZDNGenPK3iaKgV8U6Kw8Sq7BPkseE43ERYl8dFwI
	 BHrwInLBOZbXCb0CfMKp7xUZ9mzAwaJd4JW+sJhLppmXExjP8wB8TsrPz5znWGe18Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925122;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c2vmSnLGVn/DMuNk9HNU+Q8BBHW5g305Mq2PtRFJav8=;
	b=gB4OJaJGTel1PsvOa1XslpkjdUXlwIGoyFiwZHXF2UIwlvTPlr5I6y5ZJv1gTr+8QZoC
	 iPXyzdkD/OVRmxZ0BK/y8vBxLGYvN3EhOusFa/f0jZtAr1sIdpC2bH1MjQn8lF69QkGGY
	 EyLnJjJyiaogsUJ6Oa5NPos5gwgICsfHS31hcUVJVGbPpcEe05M98HDJhzqlwjABgVjKl
	 aBYXx4jxrv3iZgZ1jiNujzUmY1/3J3ooiPnus2oOuvAl+yrSbIAcfyPq8ptk3bnPxUDTs
	 yYCyHOHNyQ8ZLIIpiGKraj3liWtY8vAB8ip308CtQN1wL/WNdZkByS5LHQX89t0xMjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMGqkl8p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B79606A31A;
	Thu, 10 Dec 2026 17:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMGqkl8p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B009E1F0092B;
	Thu, 10 Dec 2026 17:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925121;
	bh=c2vmSnLGVn/DMuNk9HNU+Q8BBHW5g305Mq2PtRFJav8=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=mMGqkl8ps4ap4LSnaa+dv80IWLvGluqbgoRr3+xgtttIjNnouSLXwzlIukxnH23el
	 XR6LLRDPYlvGRWWg62i3yYJrz3FdzBbtbWbHKdGqIqfGL0hlruloVM+HJdjHISCRDZ
	 sfuVeJGuTBI+SLIe59SIJTGK/9Axr8jRO4KC5fv20KrUATYN8XQ77cLEoArO1a7VxW
	 fD5W6bF9Fo15/OZiV6pfoqvuyasE9C6vNhGbnlrYhhg7GMiLdmAidNmRaS4ouPFxrA
	 Nn2zDaIm37slMl1lqT98MKg4BTPj7/DTL1l885nxDxs+Hzm4OoRRhVZtGBfOzkxhvu
	 GWrBgpdpRj+wQ==
Date: Thu, 10 Dec 2026 11:52:00 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Prarit Bhargava <prarit@redhat.com>,
	Huang Ying <ying.huang@linux.alibaba.com>,
	Terry Bowman <terry.bowman@amd.com>,
	Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	Daniel Pereira <danielmaraboo@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>
Subject: Re: [PATCH v2 0/2] PCI/AER: Fix and document aer_inject's
 aer_mask_override
Message-ID: <20261210175200.GA1748121@bhelgaas>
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
In-Reply-To: <20261125-fix-aer-mask-override-v2-0-fb5931dc9462@google.com>

On Wed, Nov 25, 2026 at 05:50:18AM +0000, Priyank Rathod wrote:
> aer_inject's aer_mask_override=1 module parameter is supposed to allow
> injecting errors that the device masks in PCI_ERR_COR_MASK or
> PCI_ERR_UNCOR_MASK, but the hardware masks are corrupted with "&= !"
> and restored before the AER interrupt handler reads them.  Fix
> aer_mask_override by emulating it in config space accesses instead of
> writing the hardware Mask registers, and document it in the AER HOWTO.
> 
> Changes in v2:
> - Shorten Patch 1/2 commit description and add a blank line after
>   aer_inj_read() in aer_inj_read_config() (Bjorn Helgaas)
> - Use Internal Errors instead of Poisoned TLP Egress Blocked in the
>   Patch 2/2 documentation example (Daniel Pereira)
> - Link to v1: https://lore.kernel.org/r/20261012-fix-aer-mask-override-v1-0-49a0d7aeaea0@google.com
> 
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
> ---
> Priyank Rathod (2):
>       PCI/AER: Make aer_mask_override effective for injected errors
>       Documentation: PCI: Document aer_inject's aer_mask_override parameter
> 
>  Documentation/PCI/pcieaer-howto.rst | 23 ++++++++++++
>  drivers/pci/pcie/aer_inject.c       | 74 +++++++++++++++++++++++++------------
>  2 files changed, 74 insertions(+), 23 deletions(-)
> ---
> base-commit: cee9395acd8043be0644b25c34bfa86623f2b935
> change-id: 20261012-fix-aer-mask-override-6b7d416c3d7c

Applied to pci/aer for v7.5, thanks!
