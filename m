Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897795;
	b=GE0LWmDt3vTgDnRUf5j8pWeQxp3Ij83HNk9QWVwS9HuwLMlWV46VsXgHGh4yKAzI1lKP
	 h0qhuW4qSQ9WlNV9spGbb04/7rKztgj56LFqnIPGcBjgYUJqO2XIUeXFnRCPnGWA5D7rL
	 kERzS7pMLb2UUxuWBb3V4bsmrC1MtjXV0Gxgo2h5c3ZQJtI6UfzsGYw9yhHH9vQYIVuWy
	 uGbGNxYRadJ1iyRmoeq+p682vVEjZbEd+wUx/9sTfOHs+llD4TrV2rzIB7LAgWZStLa2c
	 2XGsEtNg+5vaguwkKtcblfAOckh07V/IDD+rxLpDOvzId8axq4xTkNZOQ7LQ71eKS+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=r7JJqKH1Jv04b6j8HPlozQuXJkzMab7hTLKBLti+3TQ=;
	b=BmR0HWaeByQ5H3S63C0MdhQ0N8ipRcnX06lRjtJeL6LDxf915jVZ8asWcvIQhhnPTiuS
	 0AngrhYPSOFH2pkwcaG64Lk+lc3cPvFPzfhfvKSy9Nbr6+oPDbsJv2GiA2+FFFb3Dblat
	 NbRxOpz71qF3oxgfQ9AtbjSVxa6HSh+Hgx+ZO5gax9Log2o3zXB5xi6xDpfnoLV0w+TLD
	 jgSG+XftgbLawcD/BQ9EbXKaot98yET0ANY02fI5kJ4Em9YbzaKLaIQyn3oAjdsVrE2s1
	 PNuQWH6ZekxbknjtTf7gQir8drJEnBOp3bWGiIfoHrtWPa051/5opWF/5CrFOGbZXKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=YnHpQe+B;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F42606A333
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 00:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F42606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=YnHpQe+B
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-9528b562a48so17168885a.1
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797897794; x=1798502594; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r7JJqKH1Jv04b6j8HPlozQuXJkzMab7hTLKBLti+3TQ=;
        b=YnHpQe+BlDa16qDU728XeP8wDFuu4h26EPfJsLCelcdb8HUPkirxFfSt9/LOaWEbgQ
         mmDlCcmCa1Q7KHyRAOPJegisddzEG9WLTN7TNYxylHe95Sj1IKaPK+bIlONx+T5ZyBFj
         eRm1aGabxE8Ym6yDGyzMPR95qMFX0qG7RMCpxBsWt0BBZu3N/bwYbGH0xlSsQzdktpUO
         qv5pOdTCPE3dhZnI/N1+OllPrtlZgx3bYweFAjvgedz0yQrvIJN8n8B1fQC0f6vV4lcu
         Ll69c0QfWlJOyF8S6C21n+hKnh7+2XfwasiC8udXSL3ZTjgGrl2WdJaFEQ2AqINxkLgs
         b+rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897794; x=1798502594;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7JJqKH1Jv04b6j8HPlozQuXJkzMab7hTLKBLti+3TQ=;
        b=g8IZBKUoOH6OyX2ZNAiDW+lmkW9yGY4XQbtyuTatsJig/i9BEUE3EpP2uLl0ddntzY
         ptlgrsdYi/F16qV5ppiqQC6FSPF0698mSui71XX1+qINoIEnPAZcJ0DzEKalPDQZmyUA
         QcAzHqW4Z7nM/Lk9k5ybcO6wfjvbn55p7KUvl6Ul8HEGMfwx7+0BfwpLIXUYN0ZaLv0A
         JhX7K0PJ8A1Z1FK+6bWZZY/hBXE2NcwxlPeI8O2bDHoLmDD4U+GeSZYHa0X0YX6rQaN5
         HZJoqCfJ4+5Ij35nVyAdVfP6PtxQcSGeH9QcyUjFi0jZaGyzftoeUIXAVBfkEcNudKFb
         Mhyw==
X-Forwarded-Encrypted: i=1; AL+hErHDeoSI/Kg9WHR0WoSTmpKG2QbqC+v3IhRMCLCw+feQ3LrrVmH0zXif2BVoazDHv7i0FUFmxL0YKa8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGDYMYTSHeEtuIjuiPBzk2xtq1JMu+nQpZQVtJ8ZvwXF9VbbIt
	Ob7pRD7EtWtJ7p4rdJpn2VeMSzUXCnWkjHnlX1pqshuW9nOKvLxaPdJaB+mdx3nVAh8=
X-Gm-Gg: AZFdTZeASMh3pK075moYU91DDJ6IWeNfkYSLFcjKbYsBC3LS7T7snZZwaMybsTX+Wkt
	CJOWRy+hstESRPfqeaORPycOxGutjNH0sbj2Uzthtsbfo/p5I1RJWd8LB1YtMFmm7Wo/CJP88W9
	AftKHBMVAyoiD+8yy9r9eUw3DUeJ77xGnYBldwnIZ8dod5XRy+y2IHbA/j8KL8md5kS5z81thRB
	B5CnlEiN5b7YKmv51x/9NmfnqT6D514zoQCUAqjNladZCYl12+hemU3U8upGHLNICdj5UuA5djc
	DPaILp5TBDdzmS8j2uftRWPqaOenCrq38q9ES2JBZYQegRMiIkF6k0hmJZ20zzbCmR+TB2k8Gvt
	ObsWHXxF0umaNRndJuxeQ4ZUUc6DiOz+E/yW0BT97mvW0doOwj+E2IHb66t895nJAk8CYlKS/cJ
	UR8Ik7z/Q1EDeCJu9VSmFFbmWXcIzYEjYLhOSufiSKKzVyJufC/mXPwslhzd66S/4t2E9APbCGp
	ierTOvxRgvrJg3+wHvCDsGpgYIdnXEXWddL/yrYj/+ZKJJSzmV7yzouWSYIpS4VRIpgVANrwv6m
	qPVEqDNu9KmXz2gUXumkHZOBecOFCldJleTe3MaDvdcn0FP5RVWQZ0Uax4Iv4wuxhsB1hTKIdQn
	UOToGaORJ2su7R88yyhFtKwzoaUcclz7KJ8fBjFcQUyxK1kaFg3sufA==
X-Received: by 2002:a05:620a:31a2:b0:949:68b6:db42 with SMTP id af79cd13be357-9562b3666d1mr34304385a.23.1797897793548;
        Mon, 21 Dec 2026 16:03:13 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f6b37sm666795285a.25.2026.12.21.16.03.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:03:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfnLT-00000001i2e-3hyK;
	Mon, 21 Dec 2026 20:03:11 -0400
Date: Mon, 21 Dec 2026 20:03:11 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Summers, Stuart" <stuart.summers@intel.com>
Cc: "robin.murphy@arm.com" <robin.murphy@arm.com>,
	"helgaas@kernel.org" <helgaas@kernel.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"Roper, Matthew D" <matthew.d.roper@intel.com>,
	"Brost, Matthew" <matthew.brost@intel.com>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"leonro@nvidia.com" <leonro@nvidia.com>,
	"Tauro, Riana" <riana.tauro@intel.com>,
	"Yang, Fei" <fei.yang@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	"m.szyprowski@samsung.com" <m.szyprowski@samsung.com>,
	"Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"lukas@wunner.de" <lukas@wunner.de>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
	"Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>,
	"Vijay, Anoop C" <anoop.c.vijay@intel.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"logang@deltatee.com" <logang@deltatee.com>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Message-ID: <20261222000311.GJ134039@ziepe.ca>
References: <20261217184021.GA2764435@bhelgaas>
 <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
 <75074c08e81176873d183c39aab3a3b014ecca58.camel@intel.com>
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
In-Reply-To: <75074c08e81176873d183c39aab3a3b014ecca58.camel@intel.com>

On Fri, Dec 18, 2026 at 06:11:48PM +0000, Summers, Stuart wrote:
> On Thu, 2026-12-17 at 20:33 +0000, Robin Murphy wrote:
> > On 2026-12-17 6:40 pm, Bjorn Helgaas wrote:
> > > [+cc other P2PDMA and DMA mapping folks]
> > 
> > Thanks Bjorn.
> > 
> > > On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
> > > > PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address
> > > > directly,
> > > > with no IOVA allocation or dma_capable() check. A client with a
> > > > DMA mask
> > > > narrower than the provider's BAR bus address is handed an address
> > > > it cannot
> > > > reach, and silently truncates it.
> > > > 
> > > > Return DMA_MAPPING_ERROR if the client can't support the address
> > > > width
> > > > requested.
> > 
> > The general principle seems sound, however I'm not sure what the
> > current 
> > expectations are WRT whether devices with significant DMA limitations
> > are expected to be supported for P2P at all...
> 
> Yeah I think generally this should be true. Our device is a bit
> unorthodox in that we have half of the device that supports 52-bit PA
> and the other half that supports only 46-bit PA. We have deployments
> planned to take advantage of both of these and we want to make sure
> larger addresses aren't going to the 46-bit capable half.

It is sad that people are still making narrow width PCI devices, but I
also think erroring out in the P2P subsystem makes sense vs passing an
unusable dma_addr_t back.

Also agree that PCI spec compliant switches have to forward the full
address without limitation, and spec compliant devices have to support
a full 64 bit address decode on their BARs. So it is only the
initiator that needs to be checked.

Jason
