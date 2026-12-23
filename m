Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004537;
	b=ftfZAus0dxZ/jV03fENeNO/gs/udQl4ojHkgRvag0nZBBLZdC08mRqovV+Sq+GM8PkRD
	 tRJNqS8+rnU9SkSD4kmL55V9AYcM7qMMlvfrApH3Zeb5VXX/fcsNMP9RioFqPz6xv185t
	 IpNCUgoXf3rOZv0bCSoC8i6GWQ2zjy1/k2mHFO/zIHQY3K5wv1ZHvR4k3cWccm2UutWBf
	 J3NyhiK8ufDjKczSkJeOQTIkg9PwjqSYD5pz/tRLN4okzdY+RPWlpPT0d1h9FCaXvt9FF
	 ODkAYUPy4XS7qaoHLAqrGDfkJdKcOHRwk29kezYLDs59GOCsxW5twid317SO2doMAYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004537;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=nBUaBbUb8Iz/y98jqflOvkJZ5GjVjw06T8+8t9ExFgI=;
	b=Fn+N75I3dukbPxUM2gFZiJKm4jvl2hYpcH5S30AwuWuNG4ao6FMFYGmELBA+ReDqLzFi
	 RoCw+KviaOJGDWUvMqCu++9TmBvS5esMozrXfR8Lrf84yl8YKKTLn0xB16fLegbRJa9bk
	 ZnDcIIFgyXgSg2z6BH1669TxqWv0yESK9SQrv/pgu4Ij8nmC1U8Pb1MWkzubqFXCiAMCy
	 LhP7pjowBK7bZa3gvMOdTMv69eemFj8MIGls0Xj3GohrQjydUg0j9763LbgoHYQroNUyY
	 ADi+TNfeDldelG5+1kIZ0q7e1RufLIzX0Iq3dTB9LSGxPdCPzlGIwN7S5ptcwc3zclA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mYpLqZ/q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D08606A31A
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 05:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYpLqZ/q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56E661F000D9;
	Wed, 23 Dec 2026 05:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798004537;
	bh=nBUaBbUb8Iz/y98jqflOvkJZ5GjVjw06T8+8t9ExFgI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mYpLqZ/qmMWfU6R8znRVcLpxLXMdaeSNsaoCtBit2bVl6V6WUdlC3cgtbWlLAeqWF
	 v2MoLSCrTVqTc/KvFDt2LufyLnixuI4n//TrNoCfiWn91NDrV8KiE0EwdWFFXS0I9i
	 OMRvbjN/Zt2WEFFl/3CxqIgu4BcT++igTtvj/vt1U2PmasiMfgRf9rPVbKfW9dFaZy
	 9zaL5kN+nSJoUQc2Gaofm5zOwC+d1wULzQ0iUtgzUyg/uwbYOme4cF8bMN1QU3qXKw
	 /L8pjdeP7JDSPEEEkEM5ilQLzaYNCu81DIWz4dx1SNj42ISBXjuz80UWKKGcruewSs
	 LwU84aBOkF8pQ==
Date: Wed, 23 Dec 2026 11:12:08 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Lokanadha M R <lokanadha.r@oss.qualcomm.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Brian Norris <briannorris@chromium.org>, linux-pci@vger.kernel.org, venkata.kakani@oss.qualcomm.com, 
	ganapatrao.kulkarni@oss.qualcomm.com, trilok.soni@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com
Subject: Re: [PATCH] PCI/portdrv: Don't clear bus mastering enabled before
 probe
Message-ID: <aytddutBOkuY3koz@debian>
References: <20261217-portdrv-keep-bus-master-v1-1-e0976e2cd391@oss.qualcomm.com>
 <20261217181840.1216631-1-rathodpriyank@google.com>
 <aykx_aivwtDUmmo9@debian>
 <20261221181556.503462-1-rathodpriyank@google.com>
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
In-Reply-To: <20261221181556.503462-1-rathodpriyank@google.com>

On Mon, Dec 21, 2026 at 06:15:56PM +0000, Priyank Rathod wrote:
> Hey Mani,
> 
> On Mon, 21 Dec 2026 19:36:56 +0530, Manivannan Sadhasivam wrote:
> > This is what Sashiko already reported. I presume that you are also posting the
> > LLM generated review. There is no problem with that, but please do not repost
> > what Sashiko already reported, as it adds no value.
> 
> Fair point -- while an LLM helps, human review isn't skipped in this or
> any patch. I was mainly echoing Sashiko's finding to stress that the
> bug also needs a fix (alongside deferring pci_set_master() until after
> pcie_init_service_irqs()), which I can skip repeating going forward.
> 

We don't need anyone to 'echo' what Sashiko already reported. There is a whole
lot of debate on how Sashiko's comments should be shared with the
author/maintainer/community. Maintainers may point out to Sashiko's review
comments where needed. But what you are doing is sharing the summary of the
LLM's review which is same as Sashiko (I guess that's because both Sashiko and
you are using the same Gemini models) and that's what I'm objecting.

> That said, if LLM-assisted review itself isn't needed or should be kept
> minimal, it raises the question of what the point is of having Sashiko
> here at all

Where did I mention that LLM assisted review isn't needed? I clearly mentioned
that there is a value in LLM reviews, but my point is that you are just
duplicating it.

> -- though I understand not wanting duplicate replies to what
> it already flagged.
> 

Precisely.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
