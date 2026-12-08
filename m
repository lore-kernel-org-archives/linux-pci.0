Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737793;
	b=fNbqfGw12FQ+V0uz3UaUPZ8mB7Cx4duh+wex6vvmn/eIq+ZUnrgOjmJk50vIrZw3uw/O
	 s31wfN+vPn1tZtqjsrhIlcvZqGvxd1fW/bJhcx3dH85DWvxunzxjAXYyi13ajiAnX4LKp
	 rRmrWIXnRSVZkVxNcIVa+c36hmLYWADEet3XnQXukxkppPF+7LTnrnEKoD2wXMbJxozWV
	 KmtB/lp7wa98XI3DAJR7BptsE2C8sqk/BURTopC/Vu9LSqAuqoc29RHwsmke+w+a21tOG
	 MneD68XHEM2FZ6hl8kU0DMIzWj9F/eGmvz+u2WwHXgWubCyuSFTPLpgHlATxNKebmkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737793;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent:X-Scanned-By;
	bh=xrcLzvMdEbGlgCbpFhm1WkiYMbx4h5x6Rxct2qiJG+k=;
	b=wPVUkMjyq+AOoEfOosjzPzybTbkNRqYtvVGwDKhw6mTrsIGdWD9Dg0xSjEd535wUMigN
	 SoqNItsuuwylkreqDay8udCfOawxPKmydG9fisS1Nb74fjzMcTj/pP8c3MvR7l90WjNDN
	 3LEaXGBJjXAdSCbVvNfDcFEM431mfgazubyvkiRQAX1ARVsoXDiWR23MuZaa3Ak88x19F
	 pn1/VAnJpAsbHZgcEkDGlb0qK4YOJp0LwWgH679f74r6eBlW8MHdYzXBiqgwsoXYaAIPx
	 PflR5+IlMwnmjprLu2uYHKZrrFy/60Z9GcaE4bKygdwRyouhtQnEGro9+NoVfPFXM1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="S8/hzEAC";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B99960A380B
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 13:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B99960A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S8/hzEAC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796737791;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xrcLzvMdEbGlgCbpFhm1WkiYMbx4h5x6Rxct2qiJG+k=;
	b=S8/hzEAC5fwK6HxOh0IxWHLUIg/vGyk/c1ki9Ox2eUxnD++ZOjYN3710R1K5EZinM+m8aF
	DC27DpGkE55BOGrj/F2WI8+erk/DThjUJE6OBdhzCZmOv1dgOM53M2v/K9maP7a5+wNPYO
	NZj9GqLjCQTiqPo5OM52HnhKo8WwJiY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-464-RU2gWGleO5SvCv0X9y1iAA-1; Tue,
 8 Dec 2026 13:49:47 +0000
X-MC-Unique: RU2gWGleO5SvCv0X9y1iAA-1
X-Mimecast-MFC-AGG-ID: RU2gWGleO5SvCv0X9y1iAA_1796737786
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 20ED918A5DA0;
	Tue,  8 Dec 2026 13:49:46 +0000 (UTC)
Received: from arozansk-thinkpadp1gen8.ibmlowe.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6AC1C1955DAC;
	Tue,  8 Dec 2026 13:49:45 +0000 (UTC)
Received: by arozansk-thinkpadp1gen8.ibmlowe.csb (Postfix, from userid 10668)
	id 6FDB825501A; Tue, 08 Dec 2026 08:49:43 -0500 (EST)
Date: Tue, 8 Dec 2026 08:49:43 -0500
From: Aristeu Rozanski <aris@redhat.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>, 
	"Maciej W. Rozycki" <macro@orcam.me.uk>, Michal Tesar <mtesar@redhat.com>
Subject: Re: [PATCH] pcie: increase link retraining timeout
Message-ID: <1461675b-3901-454e-b979-d26b77b3d7d4@work>
References: <69d2946e-3821-4729-98fa-28cca3012763@work>
 <axflnSEttA6qDJRm@wunner.de>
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
In-Reply-To: <axflnSEttA6qDJRm@wunner.de>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

Hi Lukas,

On Tue, Dec 08, 2026 at 12:10:21PM +0100, Lukas Wunner wrote:
> On Mon, Dec 07, 2026 at 02:56:25PM -0500, Aristeu Rozanski wrote:
> > When DLLLA polling was added to pcie_retrain_link() in 680e9c47a2293,
> > the algorithm was similar but not exactly the same: in the
> > pcie_wait_for_link_delay(), the loop would run exactly a hundred times
> > with a 10ms delay. That effectively took longer than 1000ms because it
> > didn't account for everything else in the loop. The pcie_retrain_link()
> > on the other hand uses time_after() to determine when to stop, which
> > will take in account everything, along with faster polling (less chance
> > to get a ~10ms round up).
> > 
> > This slight reduction of time retraining the link affects Broadcom
> > BCM57414 (OCP 3.0) cards after hotplug. On our tests, it uses ~1150ms
> > average total to initialize, which isn't enough anymore with exact
> > 1000ms.
> [...]
> > +++ b/drivers/pci/pci.h	2026-12-07 13:49:08.407101011 -0500
> > @@ -20,7 +20,7 @@ /* Number of possible devfns: 0.0 to 1f.
> >  
> >  #define PCI_VSEC_ID_INTEL_TBT	0x1234	/* Thunderbolt */
> >  
> > -#define PCIE_LINK_RETRAIN_TIMEOUT_MS	1000
> > +#define PCIE_LINK_RETRAIN_TIMEOUT_MS	1200
> 
> I think this macro is supposed to reflect what the spec prescribes in
> PCIe r7.1 sec 6.6.1:
> 
>    "Following exit from a Conventional Reset of a device, within 1.0 s
>     the device must be able to receive a Configuration Request and
>     return a Successful Completion if the Request is valid. This period
>     is independent of how quickly Link training completes."

I swear I did look for it, and as I couldn't find it, thought it was arbritrary.

> After your change, it's no longer obvious that the macro refers to
> a spec-defined value.
> 
> There is a pending series to allow incompliant products which require
> more time for link training, perhaps you can piggyback on that?
> 
> https://lore.kernel.org/r/20261202-b4-pci-link-up-timeout-v1-0-04fba0824d63@amd.com/

Thanks, will definitely do that. Meanwhile will get in contact with
Broadcom folks about it.

-- 
Aristeu

