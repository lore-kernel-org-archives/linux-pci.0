Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975795;
	b=b6EVK3I5G0uqovjW64GDaj2ucgxA44CurNwv2rcMEuZCCdzxxZy2UCXC0LfIwOvMOv+u
	 fDg4NIDIgaHSR0HHvwJbYQGir4tNPu8jj2x4wMOodx0xrc+GNmQj6G9J8HKW65UDR4N6R
	 Qsm5idQuC4ptvU3Fa970E0DoLwIInLu4Ok8xQVe8cx6zZ50cadVmpTz2qThh2yXwBLGIC
	 D93QCAOW+KAoPcz14V58anCv2eYzGeK0XjiZYdAhFCbmQnfSUVl1kvOtEKvxTHVSUezDV
	 CE3AK87foP5e/8KUeehLf3j7pAYql9XlGp0PxOGSx+7NQuf+UW+HNf1wc5SmghlU/cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=qF2CkRKEMxrgEY8n4/c9u3p67Rp7+ZV+hXqeHUjQ2uo=;
	b=u0F5RzgFEBXftBu0cHNmjV+rn3EzmWcOuYPxWqRAuDRHqQBycXR4jZhRt14zNTA50wgi
	 ui4gCP6WhGkb8hkhB9bOAmcGqT7/HaAXJf8+sf4lxhasoXQLo8UuimDcJecZP4IQJvz4Z
	 d1elcScOVz7XG1KfqTnOdSoS363LtjA/2IvDN2uP/EeJCKQeUa4iEec7dDdUrzV1ZMk9n
	 lSkRpq9yS0r+Tn1XdVuXspbyHBj4kDcYde3RcxRcBDKozlWg9r0of3+ROdMJaO8tj21CN
	 b26dPhVkjQB9vPOZbMVH0mM/x4ubGF7mijU8b8Ut/p5wFS6j76ED9Fv3hffKTEJPviQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WkevFLbw;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B788606A331
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 07:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B788606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WkevFLbw
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f146d5607aso49155ad.0
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 23:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796975795; x=1797580595; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qF2CkRKEMxrgEY8n4/c9u3p67Rp7+ZV+hXqeHUjQ2uo=;
        b=WkevFLbwB7XaX2FS2WX04uxdaE39IjVYWi57KJstZ8nkaou/GLatYg0Y72DFBLYeTo
         C4Hu1ZhpHAq6Fw4omsDtVCEMHJAA37JamAv6gZrZmLOFfV2nsd4URobqj8FI/RQYIOjM
         ZqGuo0dY/noyJZZx+DUsQM2oxN5fg23Qz1P761aRDRF1QLQ9RxlPL4L/oQ9GoBwd+q7Z
         enf9tgxxeblSdXz2uteTkzM0XcKSC+QMA5NQWkFeyfMDKyUGF+DbrrVzevl52EBC8+sR
         ozlF11960HY5GWzz2mzjHxBrZuIntFB8GjdjyUkYMOoFggApiiy7BzSVvMxiPpuUJioY
         NDqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975795; x=1797580595;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qF2CkRKEMxrgEY8n4/c9u3p67Rp7+ZV+hXqeHUjQ2uo=;
        b=Etsdwb3Q006pjgXcjj5ChlquHkZ8LreuZZAzxGjhxYjh5t9Oxi5p/X6X8bDR7eNp++
         MtJuQbe40+R5NpYcW4VyFf5UeKSXRrxmzQb5vE4fVpKgkHMdpkY/DEEBwMi9hJPpXDjK
         mNFfyk75wwktF5kkg358vc7VE0xjoftWB83IOHT/vi3Z0JsMWaO+iqQhyWnjGLinzG+v
         2pi2WD978EHoQwBDHkEv0rZqdUMQYUty/sJmtTfHJX+MZ1vFueOtvBI/bUfwa27ZyY8u
         hSQrdL1Ykjeu13wxaQ1inOVHevQSYLS789aUDStXI7qyR3TPDb8SP4YwKe3YJxJG5knM
         c88w==
X-Forwarded-Encrypted: i=1; AL+hErFUvchuafaTG9C/8WyMYHlsNBI6LHgeuW9w7wMljy2Z93b2B9C5sYmzHMpDc8SHWfm3Hmm2bFD76MY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeXsPtslJLMiSl8w6pErhE0xjzXSypZAMEz+e6uDKh9QCRsaJq
	jUjysU6YY2brs2AaADqtPZgOAxDNREs1dpjlyA2UlgNKd/kzPCv4GUJyS6bx2wuVzQ==
X-Gm-Gg: AZFdTZdrE9Rd7DyDH9+unLWBgmhyelu7y0ZSzo6f7FMtCYmczQAY5gi8EmtavvYPGx+
	+t9PisUQJi8BqVj9Q3XbxUGhsCYluvXZgqbVCFRt1V22Q+JRRFFgE7JFGnTswZp6ruPffXPdTKr
	7x25UNs0yl64UFaKgyqU58mqx2m5vMSi2AKP+kRMgu7jZzzYA/jC7LuZLfgxDNuxpfz6M7kUZTD
	3ckrsjS1x+hKQ1MR4p2COusf+RQR/fqtwKfReOiXjXtG9OD1nc3xomX9Nw0xKjI75QzyPUFvWT7
	g1qU+6roXXggmNEtMYFC/sUerHR/17Q8LXLWXW2gUf3PJg28vnYcI3v6R/G5xuoCZ7S5DkX6Zzq
	qzFaZLJ1ozxjj7ILYHBmQGxBmaNV4UZcyivBWbTc6x1kCR/RCjWELbaZJdAXgE/5nefEX20NnpG
	mtyajSx4R8Jz7hs0NzLTOvhrPlbzlE7Ofn/B9vAnBKdqcqJyKJ2+RY/C6RCjqLwckKqQ9j11DbO
	ods3IEGYn5O8VyA9HNCux+pdJtPWeejWsPbc1FVsq+4iDnxTWcK+81fuuOlRR7ALq7iu+lrnMGh
	wvOZjIWTbJBlIIt2Lpc3g44UqxtIaBEGviyXvI2UHWgdH+aKXyvBldBEW3GXE07rT+IaYuc1U51
	SOT1Jl/61XIgA
X-Received: by 2002:a17:902:eb8a:b0:2ec:f228:764d with SMTP id d9443c01a7336-2f48754ba1dmr425945ad.18.1796975794288;
        Thu, 10 Dec 2026 23:56:34 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm1652693a91.0.2026.12.10.23.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:56:33 -0800 (PST)
Date: Fri, 11 Dec 2026 07:56:26 +0000
From: Pranjal Shrivastava <praan@google.com>
To: Danny Gonzalez <digonzal@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Kevin Tian <kevin.tian@intel.com>, decot@google.com,
	sheenamo@google.com, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] PCI/ATS: Disable ATS when ACS TB is set upstream
Message-ID: <axusqtwAIAqVE2gq@google.com>
References: <20261120002311.394649-1-digonzal@google.com>
 <20261120002311.394649-3-digonzal@google.com>
 <aw2Gvmpwj90pM5Rm@google.com>
 <CAH1CuA86jWbK+ZOX3TJHBc0jVew+Je4Pws2ZDtLofP9qQ9_=DA@mail.gmail.com>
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
In-Reply-To: <CAH1CuA86jWbK+ZOX3TJHBc0jVew+Je4Pws2ZDtLofP9qQ9_=DA@mail.gmail.com>

On Thu, Dec 03, 2026 at 01:14:37PM -0800, Danny Gonzalez wrote:
> On Mon, Nov 30, 2026 at 6:23 AM Pranjal Shrivastava <praan@google.com> wrote:
> >
> > On Fri, Nov 20, 2026 at 12:23:11AM +0000, Danny Gonzalez wrote:
[...]
> >
> > IIRC, Leon's patch [3] has a similar walk for P2P routes in p2pdma.c
> > (see pci_p2pdma_path_blocks_translation()) which also handles the Intel
> > SPT/UPT root ports' nonstandard ACS Control that a plain
> > acs_cap + PCI_ACS_CTRL read misses. I think we could lift out the common
> > logic and use it at both places?
> >
> 
> Makes sense, I can work on adding a shared helper that also handles
> the Intel SPT/UPT PCH root ports. I don't think the patch mentioned
> has been merged into mainline yet so I don't think it is possible yet
> for me to update the logic in pci_p2pdma_path_blocks_translation()
> though.
> 
 
It's already queued in pci/next [3], thus we could base v+1 on that and
switch pci_p2pdma_path_blocks_translation() over to the shared helper
in the same series (just call out the dependency in the cover letter).

That said, I don't feel strongly about it. Keeping this patch
self-contained also makes it easier to backport, so adding the helper
here and converting p2pdma in a follow-up once both land works for me
too. Whatever you prefer.

Thanks,
Praan

[1] https://lore.kernel.org/all/20261110003353.1824793-1-dmatlack@google.com/
[2] https://lore.kernel.org/all/20261001233338.918408-2-praan@google.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/commit/?h=next&id=9469bccaa3526dc3896cd59d4f25093fa1ae9a65
