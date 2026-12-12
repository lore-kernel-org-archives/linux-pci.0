Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042584;
	b=SruMA9NHg9sNSnlbJm4HCR2Ppjk/kEoVOkcCP4H1LE5FpJmAmh9DH+UQ7sKDQQb01lHm
	 CEtE0oPwJmWZjMpMIX9bl5CuPrk6q5SeP5ScOFeVYW+0Yro50Zkpv24sJD9C7/qkykfWD
	 18RZTpWSRqbCcjkBZ76LZ+E1IdH9qyVbEX5fdMAUDGYZa+G9m4wgEM+MxRaq0Y5Vwb/6D
	 2Aj2X+/1qywtmfUthkNIv/0/ZWigiXLY/deuVyGGbQAz5YvZk13x2jHJOccjZc2iEk9Iv
	 TBFpbD+rbc9vRrCHTmvPeg190D7QAtTcLY8DebWSnNUZXVR95lFtQb2KQ3XqEQGppEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042584;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=sYngKzMfCYG7jR+bYjAExyE1U2GgIXmnUa6CTN0dcV8=;
	b=VaODL0lDep9t+aZfJ0VGa9RFfaQL+V2GdMc/yXH2T0C+ERENzRZNT8mnfFoSN01eXiKt
	 aQJBUOrzCowMO4Zj+vZ5CWDVVZE21IIAMafrtNKcnDQ3unC3qZzZ5u03K9q8txaiO/LSO
	 dvMXk8UQGMHvMWNtg4BAe9RQR292HPJMLCTQMEwBpa6c5qL9IEQoR/P6QIrumLaFGEMLI
	 H6QL4GqI9tColL5j3csTVpIIbBPKAkFL+V1EX6r1l/mIn0nq3rdJaIV6Z6ZLMTA9y+TqK
	 SpocahxEuzpGTsPb9RfZd4xmIDegqI33J3QKM6vRysyVv/OtRHKgZMUSeIz1BkaIEbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEQyu1et;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EE1606A31A
	for <linux-pci@vger.kernel.org>; Sat, 12 Dec 2026 02:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEQyu1et
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8582A1F00936;
	Sat, 12 Dec 2026 02:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797042584;
	bh=sYngKzMfCYG7jR+bYjAExyE1U2GgIXmnUa6CTN0dcV8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UEQyu1et49vs0KyPQujEd2wghK9rEVa0UAbFCjJzRljMdnLxSidRe8cDoERiT4f92
	 cibGIauPwoJBiH1mXpYElid3OlcjZUfaQxkUSpPdRkBGnR+zXKkv6VvlamTsRqYQEb
	 t9pIE9qxAUk3/vQAeo1RaV+ZfpbhpPtLl2yjZr7md1ccNhuprzaptd6ECossdAWm5z
	 eVbCOXVvxpZuPIJ799RB28mm56doCYnWmRS7kWcE8n6x8UfWDqiZxTQWLQdF2CMe0T
	 58m3qJTujhAMyCeQkwARSInPUKgDCjA8blRe7nFHGSRukv1Pbh+W7DrCUQF6gmBN47
	 tECe52jWJREBA==
Date: Sat, 12 Dec 2026 07:59:28 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Christian Bruel <christian.bruel@foss.st.com>
Cc: lpieralisi@kernel.org, kwilczynski@kernel.org, robh@kernel.org, 
	bhelgaas@google.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	linux-pci@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, fabrice.gasnier@foss.st.com
Subject: Re: [PATCH] PCI: stm32: Skip polling L2 acks
Message-ID: <axywUT07pWd8KyTF@debian>
References: <20261208165239.962501-1-christian.bruel@foss.st.com>
 <axrT4G2ffQl1v-lW@debian>
 <29424300-1c48-4abb-91e1-795730cac93d@foss.st.com>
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
In-Reply-To: <29424300-1c48-4abb-91e1-795730cac93d@foss.st.com>

On Fri, Dec 11, 2026 at 03:26:44PM +0100, Christian Bruel wrote:
> 
> 
> On 12/10/26 17:38, Manivannan Sadhasivam wrote:
> > On Tue, Dec 08, 2026 at 05:52:39PM +0100, Christian Bruel wrote:
> > > STM32 PCIe does not support L2/L3 Ready, so the poll is not
> > > meaningful here. Thus set skip_l23_ready to skip polling the L2/L3 Acks.
> > > 
> > 
> > I applied this patch, but realised very late that the commit message is
> > misleading or incomplete.
> > 
> > What do you mean by 'STM32 PCIe not supporting L2/L3 Ready'? Controller
> > initiates the L2/L3 state transition by broadcasting PME_Turn_Off TLP to all the
> > downstream device and the device responds back with PME_To_Ack and then
> > PM_Enter_L23 DLLP indicating the entry into L2/L3 Ready state.
> > 
> > So the statement, 'STM32 PCIe not supporting L2/L3 Ready' is quite misleading as
> > it is the property of the device, not controller.
> 
> You are right. What actually fails is the LTSSM status read through DBI
> after the PME_Turn_Off broadcast. Their is a timeout occurring during the
> DEBUG0 read, before checking for the L2_IDLE or DETECT.
> 
> The STM32 does not support L2. Sending PME_Turn_Off seems put the controller
> into an internal idle state but without transitioning to L2_Ready
> 
> > 
> > > Similar issue was addressed on imx6 platform:
> > > https://patch.msgid.link/20260114083300.3689672-2-hongxing.zhu@nxp.com
> > > 
> > 
> > On i.MX6, controller doesn't support querying the link status post PME_Turn_Off
> > broadcast and hence this flag is set to skip it. Is STM32 also has that
> > limitation?
> 
> Yes, the LTSSM DBI read becomes inaccessible after PME_Turn_Off is sent
> 
> A better commit message could be:
> 
> "
> The LTSSM state cannot be accessed on STM32 PCIe after PME_Turn_Off has been
> sent. Set skip_l23_wait to bypass the LTSSM state read, similar to what is
> done on i.MX6.
> "
> 
> What would be the preferred way to fix it? Should I resend the patch with an
> updated commit log, or would you prefer to amend it locally?
> 

I've ammended the commit message, thanks!

- Mani

-- 
மணிவண்ணன் சதாசிவம்
