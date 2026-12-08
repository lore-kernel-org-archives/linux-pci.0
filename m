Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690377;
	b=YfzEILvtWJcqs6m79xB79junCTo1z51uJyxNO4I4DvCJqVL1OQgHQF87sv08pWbbt+lu
	 WeXB//PWQDzODL0ehY34Mk0Bhv4XKENXiF4hufLWI7MQZXFJuvxoNJRh/P7HKdiKF5IBF
	 wf5YmvA8XapAoBNrKtQOtWqjSJnHSjEa+kY8CpbNQqx0fIpGda2pULv17RYlmtW3CXgnK
	 3P0kHs4hjuH0Msu9aYehWaIXnHNlmelav3Ga8lUzVWQlXtK3EjkgoBaPYqAVj2YPT+x8w
	 bZgqY9k/94YDvyoU87IMV8LQAiLafvBMS5Nm2tDRdTFJkThY2+bE8ZOuW6QXggUlsWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690377;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uYZuPTtXZIqUpKt5/Ht5ubf/7dGAA20CuxfOQRhT+qc=;
	b=jNn2V6FiVlSBZhXX2noeXnmnn8+VfnybWn6PNbU6+KEUHk1U2D+8DD1+yHvIy7AjXHtw
	 pPMPzDDish1CJhmWGfYCC7Wm+2mM7ORQ0wIyhJFZtdoCbEHcw50kzE82Iqrko0Om22aFP
	 LlLHlcjjhpvDglr/omkfwlxHxM55WhQ7FVi5D/JL8XyW/ykOI/k4ab/wQVL0+IjouQl0b
	 Zks6WQHaGmE3dddEAiN357OTIdDTseCHC/uqUSj225PZdA4Yje04Vn+U7k3hNGyYmaGQd
	 M3xWk+HSgC/VOooxRuEozz1OweEFhuo8IlOyxeIO3ZKe//hhUX7GZN2sl1+yMYbvlVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDHQ7shU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47349606A31D;
	Tue,  8 Dec 2026 00:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDHQ7shU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9A171F00A04;
	Tue,  8 Dec 2026 00:39:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690376;
	bh=uYZuPTtXZIqUpKt5/Ht5ubf/7dGAA20CuxfOQRhT+qc=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=GDHQ7shUAAizkIaYreuV5h/fBYfLJcaeDjm6JU8JStGEez0ecPnxdyLKOx3q495uK
	 jb51SVx8wXhrgaDR+In7zDfJ8Z1zJjkDsi3hWSYt2jcDzZ99f5H8QXqCH6AvNOqRED
	 8EdTbOb3J8JQKgShmkOe1v7TwD+hjSYt6tA+bo5bNNK4emibcuYuEpjwfwBD74EBFV
	 4MMOhBTfO1uEhjEoYbUZPgviTZkvz1XibycJLxi2LR77er7Y+ymw3jzNzGUPjVIfnX
	 KSE+kEU0wzyOkxpVk1cas3LdwBY8kJTr1uZ033HoH7kvh+2LNm7ScKxSP+8fDke260
	 89JfuqqgEKwog==
Date: Mon, 7 Dec 2026 18:39:35 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: "Li,Rongqing" <lirongqing@baidu.com>,
	Philipp Stanner <pstanner@redhat.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: =?utf-8?B?562U5aSNOiBbUEFUQ0ggdjI=?= =?utf-8?Q?=5D?= PCI: Fix
 pcim_iomap_regions() error path rollback and leak
Message-ID: <20261208003935.GA1526030@bhelgaas>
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
In-Reply-To: <27c4c4d50f9340a0a1a73336f28f7ae3@baidu.com>

[cc->to: Philipp]

On Mon, Dec 07, 2026 at 08:22:04AM +0000, Li,Rongqing wrote:
> > From: Li RongQing <lirongqing@baidu.com>
> > 
> > pcim_iomap_regions() has two problems in its error path.
> > 
> > First, the rollback loop walks every BAR index below the failing one and unmaps
> > it, regardless of whether that BAR is in the mask this call was asked to map.
> > pcim_iounmap_region() matches devres entries by (type, bar) only, so it can
> > release a mapping that an earlier
> > pcim_iomap_region()/pcim_iomap_regions() call made. The driver is then left
> > with an __iomem pointer that has been unmapped and a legacy table entry
> > cleared. Restrict the rollback to bars in mask.
> > 
> > Second, when pcim_add_mapping_to_legacy_table() fails, the current bar's
> > mapping is not released: the rollback loop starts at --bar, so the failing BAR itself
> > is skipped, and the mapping stays registered until the driver detaches. Release it
> > on this path as well.
> > 
> > Fixes: bbaff68bf4a4 ("PCI: Add managed partial-BAR request and map
> > infrastructure")
> > Signed-off-by: Li RongQing <lirongqing@baidu.com>
> 
> Ping, thanks

Philipp, any chance you could take a look at this?

> > ---
> > Diff with v1: s/bar/BAR/
> > 
> >  drivers/pci/devres.c | 6 +++++-
> >  1 file changed, 5 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/pci/devres.c b/drivers/pci/devres.c index f075e78..9bdb4de
> > 100644
> > --- a/drivers/pci/devres.c
> > +++ b/drivers/pci/devres.c
> > @@ -689,14 +689,18 @@ int pcim_iomap_regions(struct pci_dev *pdev, int
> > mask, const char *name)
> >  			goto err;
> >  		}
> >  		ret = pcim_add_mapping_to_legacy_table(pdev, mapping, bar);
> > -		if (ret != 0)
> > +		if (ret != 0) {
> > +			pcim_iounmap_region(pdev, bar);
> >  			goto err;
> > +		}
> >  	}
> > 
> >  	return 0;
> > 
> >  err:
> >  	while (--bar >= 0) {
> > +		if (!mask_contains_bar(mask, bar))
> > +			continue;
> >  		pcim_iounmap_region(pdev, bar);
> >  		pcim_remove_bar_from_legacy_table(pdev, bar);
> >  	}
> > --
> > 2.9.4
> 
