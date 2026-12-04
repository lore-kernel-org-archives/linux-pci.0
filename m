Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347704;
	b=uvED2vAub87cf+pv8FHhj52gMnwvskjPA5ocOH/o+eF8UXSKRrf9MPKy9cnxHgQ6z8x4
	 U8wY9mRe43zf8HyaLWhbEIMRM84YAjruzFY2otqgFpcH0ajC+souGcEjC+8G/yQUxXYbU
	 iloJowXZBsDWpJpRQPYQwNnaxqdZHNqZV/7WLEpiVmRipIT1x6LpyPDQDUW7anaLG5kVX
	 gDTVqQ3MvBNEkYG2E3GZ3xyRKQx53qBIzs9jWlETcc1jxDYPqP8AK9silqISLaoe6kp3c
	 00xipqBeCijW0qpGKmFvox7P9xrRRnKBTy3upHNdThrlVxCes8e1wPXWn8U+2hNmSvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347704;
	h=DMARC-Filter:DKIM-Signature:Date:Message-Id:To:Mime-Version:
	 References:In-Reply-To:Content-Type:Content-Transfer-Encoding:Cc:
	 Subject:From:X-Lms-Return-Path;
	bh=TiZdgE5UFhCfueKChkuqJle+0qr6PChfg7w2st/G/B8=;
	b=0JBTiOyZUB6Z40NjDcENtkflPTROUm6uT5GqMKda2wbwboceD39lIWaf50FtO8FNsaPz
	 4L6MHztMkaQ2ClmXZgSWUY3iafbsID+ub9VDrayS2sFjLvnucgsgI4/81ERHxdqJ7LIFW
	 T5BQAxje9De6dLiICsGYoMwxUPdkqhfq22nKwykBqwZofHA8g/2St7RwjufNiXr4lt0QX
	 kzQFNccdda9KQ+z16A5Jt38XtD03hIgmJSPqvUJ+GVrqPcTnUBjFo9Rs5rAagU7HaffdY
	 iTLOw4LU/ZyMJ9Aa/GnVdYVM7Kd6SmeAGujVlN1C0GAFpJDy6xX+3Ncd866Bi+n/TPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Wd5eJXxE;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D948C606A322
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 01:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D948C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Wd5eJXxE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796347694; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=TiZdgE5UFhCfueKChkuqJle+0qr6PChfg7w2st/G/B8=;
 b=Wd5eJXxETF6KVEdpKEfOqm+sG/8AdKoLCALw0D3H/epATEfkqpyso0/y1YWXZrr86JJXaY
 5a1GmakJ/fk9A3Dy4O0bkprNPDPCMjBzCSxtTnIXnoD3fNlJRSMvssnzbuF8I+DJ+LRa0Y
 sCDSbWHIL/gOZYTJuj5uk5bCVR5Nze892r/FJaonyc25n7wj6gWxBxjK6SA/BUzzO8r6Gf
 nERWiimeis0qYhLZTZkpNfzqFLEmgpq4W+bKZGijFomvf4rjo6JRkh4hucbCnXq/jKK4Is
 2r7W+ukPTanW3U0DO+ByusbhFDey53BDS5QQCGxSL0dMspjTNYN16hOCuilTzw==
Date: Fri, 04 Dec 2026 09:28:09 +0800
Message-Id: <d9210bcdf73fbe1ac8b6ec132865609a3ed68688.2b7954a3.af28.4c2a.8f04.ec71b9fb00da@bytedance.com>
To: "Keith Busch" <kbusch@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261013223543.395054-1-kbusch@meta.com> <16e8bc03-42c2-4bc8-bce9-dab49aad66b8@bytedance.com> <20261028150712.GA16374@lst.de> <auIRf1QATQjVDtkH@kbusch-mbp> <d9210bcdf73fbe1ac8b6ec132865609a3ed68688.9ea1a2e5.340e.41d7.bbaa.69129ddcead9@bytedance.com> <8d42a690-79f7-4431-bffb-73decfc97dad@bytedance.com> <e5de8bb4-6605-47f0-98f0-d7246602e566@bytedance.com> <20261203080045.GB29002@lst.de> <c41a71ff-1011-4049-a674-25a083045266@bytedance.com>
	<axGPT_fnLZ7VjT4Q@kbusch-mbp>
In-Reply-To: <axGPT_fnLZ7VjT4Q@kbusch-mbp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Cc: "Christoph Hellwig" <hch@lst.de>, "Keith Busch" <kbusch@meta.com>, 
	<linux-nvme@lists.infradead.org>, <linux-pci@vger.kernel.org>, 
	<tglx@kernel.org>, <namjain@linux.microsoft.com>
Subject: Re: [RFC PATCH 0/3] nvme-pci: dynamic interrupt moderation
From: "changfengnan" <changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+16b12172c+294273+vger.kernel.org+changfengnan@bytedance.com>


> From: "Keith Busch"<kbusch@kernel.org>
> Date:=C2=A0 Thu, Dec 3, 2026, 23:48
> Subject:=C2=A0 Re: [RFC PATCH 0/3] nvme-pci: dynamic interrupt moderation
> To: "Fengnan"<changfengnan@bytedance.com>
> Cc: "Christoph Hellwig"<hch@lst.de>, "Keith Busch"<kbusch@meta.com>, <lin=
ux-nvme@lists.infradead.org>, <linux-pci@vger.kernel.org>, <tglx@kernel.org=
>, <namjain@linux.microsoft.com>
> On Thu, Dec 03, 2026 at 04:14:36PM +0800, Fengnan wrote:
> > For me, I hope Keith will choose a direction: DIM or non-DIM, and then
> > I=C2=B4ll move forward in that direction. DIM is fine with me, too.
>=C2=A0
> Sorry for the slow response on this.
>=C2=A0
> Let's forget DIM. The DIM one mostly worked around it rather than fully
> committed to using it. Maybe it could be made more flexible for this
> driver to use it, but let's not wait on that.
>=C2=A0
> I think we need to move the hybrid irq/poll handling into a generic
> library, so this isn't nvme-private. The idea is a timer-driven irq_poll
> helper. I have something on top of the disable_irq_noflush() series,
> with nvme-pci built on your non-DIM version. I'm just trying to reserve
> some test equipment to run it on right now, I'll post it once confirmed
> to be working.

Cool, then I'll wait for your new patch and do some test.

>=C2=A0
