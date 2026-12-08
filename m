Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741579;
	b=DdOP3oS23ZmRC21RH1m7sNQLvzZQEdZhB+oz8Ln7lCduWfEGNqhkN8IoSs7ih2qS37cF
	 8JZAcQdC9EmAreuHjydnVncCzu8ZGmaM1RURHjBwIsRtvV0Nk1n8V4tuk8/79tH2DO8bj
	 C1+bCoiAaK1TeLw1dNs4lPoStRO/5wRcs75Og/8/m/U5Fzi/ZBlIqy6S6VDyuGbX/JpLm
	 /rWMgWzN7356Pc+jHJc9OXACxXasAvvrOy7x6oL8k1DK/3chXdw4YGqSnxjT619VM+n7G
	 5qVBCIWykfswgRwZZp7+URRw0e8OhQQp5xOpbf+0PGnW4C8oc9ngen6Nrff/TunNwlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741579;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=fHRMy7CM/lMF1tE9NUpw86hNJPUPbrCxhAAMdrM/0Ok=;
	b=ochCEiejTRgJgG3h5+xMor6Ln2qti4Cu3q1GasBDBtkItPLmw11jc/T6bqzkgKCO5XT9
	 KkgaXSniw/5ytRqo+HrBIGp4NDCv2oz5KxlviT7jGHQzLX3hDLuM6SAg60CAlKLDyRRtA
	 gvIXrn2rIYg1bK56gOkzbXnAk5U2/2IlFTuUtf1dGgeIN0zZoVOvrBp3wqBZfGzrUMkM8
	 DHf6qxucd0v5USOU4HukWoWC0ZSJB0MKucx9GyNdTaqMQIgVBOHqvgqhtS19ZyCznseQM
	 qc70UyiZ42+JwQHWPR2JhxFKS8bstQzgAEQRemFqtZ26xbxC/0t0IXfyya+QzTdccsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZHUX5/Hw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F41606A32F;
	Tue,  8 Dec 2026 14:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHUX5/Hw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18ABD1F0092B;
	Tue,  8 Dec 2026 14:52:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741578;
	bh=fHRMy7CM/lMF1tE9NUpw86hNJPUPbrCxhAAMdrM/0Ok=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZHUX5/HwJfQktdkL7bFQ9joAclFIKndfzF/vtztfQ/cCdKhndEekjNC1VK9L9XMTj
	 aHpciGm6uocgNX/CWO5EqCrNLjchWbREymHgAGP8sXaYJ+g8W/l+W6Oayb/ie476WF
	 nn19G3zrV20Yqz7OlEII2rVktwnbuntGFhcBJdiHmB4/ft2afUZE++lmz9O1IsGWIn
	 jHmyu8KB261pLPd96vmQ21yHSmXYJS8VOI/IcH4QbFG3f5Cxu45tuCXZwgoDm1Ihes
	 tE7lCCxrQuwNAmbr3/LJR8sjOQa2S0TKABjxi++fT+f3IXkBWIcLoQzT6zFg73aXbb
	 rS6+A7LGYYAag==
Message-ID: <f77640bd-0467-4dbd-8057-99c69addd0a6@kernel.org>
Date: Tue, 8 Dec 2026 16:52:56 +0200
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/6] PCI: rzg3s-host: Create the INTx IRQ domain before
 setting the chained handlers
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
References: <20261203093224.247349-1-claudiu.beznea@kernel.org>
 <20261203093224.247349-4-claudiu.beznea@kernel.org>
 <sashiko-outbox-247573@kernel.org>
Content-Language: en-US
From: Claudiu Beznea <claudiu.beznea@kernel.org>
In-Reply-To: <sashiko-outbox-247573@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/3/26 12:27, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] PCI: rzg3s-host: commit message inaccurately claims NULL pointer
>    dereference
> --
> 
> commit 8c172626e9a84925ccbde1ae471b365b192d36ff
> Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
> 
> PCI: rzg3s-host: Create the INTx IRQ domain before setting the chained handlers
> 
> This commit moves the INTx IRQ domain creation ahead of installing the
> chained INTx handlers in rzg3s_pcie_init_irqdomain().
> 
>> rzg3s_pcie_init_irqdomain() installs the chained INTx handlers before
>> creating the INTx IRQ domain. Since irq_set_chained_handler_and_data()
>> also enables the interrupt, an INTx interrupt arriving in between is
>> handled by rzg3s_pcie_intx_irq_handler() while host->intx_domain is
>> still NULL, which could lead to a NULL pointer dereference. This was
>> identified by code inspection.
> 
> [Severity: Low]
> Is the commit message accurate about a NULL pointer dereference here?
> 
> rzg3s_pcie_intx_irq_handler() only passes host->intx_domain to
> generic_handle_domain_irq().  In that path, __irq_resolve_mapping() falls
> back to irq_default_domain when domain is NULL, and handle_irq_desc()
> returns -EINVAL if no irq_desc is found.
> 
> So before this patch, an early INTx interrupt either fails with -EINVAL or
> gets dispatched through an unrelated irq_default_domain, rather than
> triggering a NULL pointer dereference.


Will update it.

