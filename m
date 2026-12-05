Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507927;
	b=VWTbHsxxfzF1ZAphXx/h46vStfoj3ddW3B+sFdyhTKdXKYeWYryWd6I3wLXexGHhvoHQ
	 NDa+4vxfXKoAm0guH1uYFy6pDRvgELWMW39nE4Ang8hyGdtg07T5p4AVNF6M7EZ9FUlXb
	 lpAjrjDL3GGB0ebBo3oi9NNbruESuSTtio8DB1VDb5/ZFukAtmCCNoQ8obnQYNu/73+xy
	 +Uc8EaPqlWQpAl2XPdX5wQ/dnAwL6qRB+b/KIDH6wRxH88oHgPOgFz+nPtp1huXOlKaw3
	 5kpge7y6t24z3Efe5cKdzpI1u3JJ+E4jTMIcXQjNn1WbXcndcu7EhcQsI3FEsfuQNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507927;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=fGpBcjOkSxrTTKLkEl7ZX5Wwsu6gTOP+4G1PngR0S2s=;
	b=wcQjg74zOIU5VTorXMS0HjIh3DKa9eXxYjUj8kC0EWNnThhrntcukx6A0sQRtmsQfm81
	 8pKmFnrkrUMHcqWRsuuMnoBTtgXdhSRGpG+ImEeK+TxW5UYUb9c0381uwvUtFsC280/94
	 nG8edWK1W0XpkOogJLeAF/peXUgLENch0GjjUMA4DM5qT8kWLqDovq/tthjx9oirBJNYP
	 TfHYuItX4EY+5qMOYI5UcdVkwjRL+V2mDOVgkuPFUTyE/9etI18CFX7AR/Z9XTLNMwcq+
	 znnCOFbrRSNkVADoBibRCzn7EkaT5neZ28FPJA5PYtXsdkN8GafILjjhfYjyWsn+8/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Os4+VOPg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1429606A31F
	for <linux-pci@vger.kernel.org>; Sat,  5 Dec 2026 21:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Os4+VOPg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5061F00936;
	Sat,  5 Dec 2026 21:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507927;
	bh=fGpBcjOkSxrTTKLkEl7ZX5Wwsu6gTOP+4G1PngR0S2s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Os4+VOPgOi1dAEjc95aUa79LfktG65aTs1JcqlqN91U2hY2A6i8V0zCf5TELKZF7L
	 WnmijcfEutLzgUA/BV417smRhDPVYbCF27x/7FSe6esrYJR9/qwd7zckGrNmu4ao6p
	 Qt+L6jRZyhpuqSPzMaAG0t05uh9agWJPofJSyTv1x1FyxcosOuq0XUf0RxyPHozUFi
	 trUC63/6f5egl13qNi28Z8EvcRe4+W+nKPKiWGPpqwj0aokjQ/2EDOCszEC7lUMRPR
	 HtztlLCDJgIc6asW8oCroDANznsFHsFUGYZ5FW9SFTx9U1pPBp/dB2+vO0OgEjjo7U
	 KCtAC23KOrgKA==
Received: by pali.im (Postfix)
	id 81212A1B; Sat,  5 Dec 2026 22:58:44 +0100 (CET)
Date: Sat, 5 Dec 2026 22:58:44 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: Martin =?utf-8?B?TWFyZcWh?= <mj@ucw.cz>
Cc: Filip =?utf-8?B?xaB0xJtkcm9uc2vDvQ==?= <p@regnarg.cz>,
	linux-pci@vger.kernel.org
Subject: Re: [PATCH] libpci: Add new direct HW access method intel-conf1-ext
Message-ID: <20261205215844.6gtruopdhm4bqdh6@pali>
References: <mj+md-20261110.152044.70145.albireo@ucw.cz>
 <20261110160806.10142-1-pali@kernel.org>
 <mj+md-20261110.170232.70166.nikam@ucw.cz>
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
In-Reply-To: <mj+md-20261110.170232.70166.nikam@ucw.cz>
User-Agent: NeoMutt/20180716

On Tuesday 10 November 2026 18:02:42 Martin Mareš wrote:
> Hi!
> 
> > Introduce the intel-conf1-ext method, an extension of intel-conf1 that
> > allows access to all PCIe registers, including the extended PCIe space
> > starting at offset 0x100. This method utilizes four reserved bits above
> > the bus bits to represent the extended PCIe registers.
> > 
> > Currently, on x86 architectures, this method is supported exclusively
> > by AMD Family 10h-18h CPUs. Newer AMD CPUs require a setup that has not yet
> > been documented by AMD and remains unknown. Intel CPUs do not support this
> > method yet.
> 
> Thanks, applied.
> 
> 				Martin

Seems that it was not applied or published into git repo yet.
