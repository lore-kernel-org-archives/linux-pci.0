Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.166
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798014250;
	b=5ahqIfpzhdFdcK0nKSukMcdQFuC6mJZKsabHuiOjvZrC92UCcbXxlBEiRFOT63KePnyF
	 hQZe41pIi1ENRvCTsYVxa4ZutLQxybE1LsqCpZpd1KZrG1VV4M0GHD7pIaN1DZY/Rt8D8
	 onyZ33e4VLWo+r7T8OWaFa7EZ9PUidFn79Y7cWXDOM1eD/q6Vmmz8QGEcP4aQ2hnKqXej
	 6G8aGX7OpO8HYjUV1jcYeFQdOmDNq16H/c7ZAUgDJmAn7rDcA7uJF73Z3MUPzLpQd3IgK
	 gUDGQs66Mmb0kGsly3bMqKZ9Jmco0U9BRx5wOhclpGowFP5JeHvKUy5ZcGoh9ge3SOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014250;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Date:From:To:Cc:Message-ID:In-Reply-To:References:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Priority:
	 Importance:X-Mailer:X-Originating-Port:X-Originating-Client;
	bh=rlNZanl/iKWOo3FNILkLSkw83hzsEkgGGzMonZd3gCo=;
	b=E2uXnArUJ0l7DY72c07oNRKQ9igrsxCi/nhzxCvu84jkeHf0xuG/Zx+EBdY4T6c0UUZX
	 sUjscXj2tiara4fHUZg4dlHYucYGXWYWKy5qAHvi+5WFIvnNRYvwWIX/5COdNv6Dx4EnM
	 dIXUfsyTWr+uq/yI0eEizIJEZ/0zqQUsJmwu7d6IzTZy5cQa3ZqXKoWjDxOX1OJUzOPfV
	 blFZoOTe8HQ0usFluswuZOQJa52BiEizuVrwe0V8BPTUUtHbuhN252XTKTrBSNGGHQnWo
	 +6e4M+NRUU4gPc4Wc8kjxG8VmSWS2oHadOlre1Xdj4sDZrLMbkCtdkZJSjgbSzuCuSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=silasmueller.de;
	spf=none smtp.mailfrom=silasmueller.de;
	dkim=pass header.d=silasmueller.de header.i=@silasmueller.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=npHQORYu;
	dkim=pass header.d=silasmueller.de header.i=@silasmueller.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=cBHu3lsz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.166
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C15606A33E;
	Wed, 23 Dec 2026 08:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17C15606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=silasmueller.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=silasmueller.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=silasmueller.de header.i=@silasmueller.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=npHQORYu;
	dkim=pass header.d=silasmueller.de header.i=@silasmueller.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=cBHu3lsz
ARC-Seal: i=1; a=rsa-sha256; t=1798014227; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=bwjZH2aDDFnvT0JoKIWJb3fpWRDdczvCkoH14LKciFvOXZVCWt8hFLdWKeH8JpxBnB
    Ieb68rGPljbsGZuDolPDJ7f3qalcICacnCC6jAdRYD306kpJgKjJlmo4G4asxRMUGG8K
    +Ulr2sa3t8Bh7NKpNLNuPkMcFS1d7q63o8iDG53gdeihK/Ahoi+TKz1yAyw63yWg2/cY
    fruahqVlY6HBXpChFCJJ4aNTGvQuoE1OwDQz3EzZT38dplaHtceoVCKdaxb2V5bc24y3
    pJ6T+4Te3PTfzqWnXuAlHExmkGcp4qZ1DCjp3E1EiSz/NUBG/kd9BpgZ0TubmkHGdDcX
    hQsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798014227;
    s=strato-dkim-0002; d=strato.com;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=rlNZanl/iKWOo3FNILkLSkw83hzsEkgGGzMonZd3gCo=;
    b=LYBX30EBzYrswG/MdPbH0h+HeAj+lRbnue/6Ql2tk9qZK53Nzq8pF4dtrvI6odqTYP
    vB7sU0MffSngh1QGc3frutmwtZkSaiRA4f5vvZBxtP1F7qJKsfjrwawF4L6kucOWHQY1
    GLaMCncN/gcM+gmi4CTaTivJJSh4lioA7A3Jfx5pAnAQIsTRRoSpJEDy1RlPvtxj4qPO
    r5yld5KTB43GnNPw+zYRD/VOChTvML+i8tQ40WEWQlImBL2D+EYw0zU8c02GqMC6OxBm
    TH9ncPCa7HkQnt6DP1uWRDsbJHuZeg7aiHJg+XWGvHx38+xYMY1po1+n78YEofr4bWmj
    WyKg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798014227;
    s=strato-dkim-0002; d=silasmueller.de;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=rlNZanl/iKWOo3FNILkLSkw83hzsEkgGGzMonZd3gCo=;
    b=npHQORYue464EgoIL+Jv2Ki6dvAT58Z2TtJPPFOHgyCvYUhPBWccKDQM2GK0AG6Ggs
    7L0lmTcEekdzscfBxOq1HgWdurIg3bHm/6M0YhjAdLgsT+wfBJ4mPD9XRVx62Z2m9/d3
    bxps4tliBe4KiLUN1WkgZ93Mlrz25nd0WegB+sWRpp1wt4QjyhxRugjQTCMyNl5GDJYh
    nHKz1rm8OUiJWTWQ3DDwSfy8l7IpxSjbqUqlxTYOKl+MHNHYCf5xlb4efokcEzlf+OwS
    /r8M6laoNL6Et6B2th31opZK2dolsjc1M+L/TygX5wIsCELk/ABak0bvpwcHj0QyFYrj
    gxYw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798014227;
    s=strato-dkim-0003; d=silasmueller.de;
    h=Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date:Cc:Date:
    From:Subject:Sender;
    bh=rlNZanl/iKWOo3FNILkLSkw83hzsEkgGGzMonZd3gCo=;
    b=cBHu3lszWeNxMLb7B/CrmSr14l38A7DK8aZUsXgOWUWQjjlD8AJuYNdrbzeBvKtYhb
    ffB9R8lsfx8Jv4yjE4CQ==
X-RZG-AUTH: ":K2UQfVWqW+xBL7FsIGMkiIfpnrOk5YR9njkZ1CfI9YgF9JSN8527q1LYilyENBJlTxuwxeq1"
Received: from open-xchange-core-mw-gw-9.open-xchange-core-mw-hazelcast-headless.open-xchange.svc.cluster.local
    by smtp-ox.front (RZmta 55.6.9 AUTH)
    with ESMTPSA id Id65162BN8Nl622
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256 bits))
	(Client did not present a certificate);
    Wed, 23 Dec 2026 09:23:47 +0100 (CET)
Date: Wed, 23 Dec 2026 09:23:47 +0100 (CET)
From: =?UTF-8?Q?Silas_M=C3=BCller?= <github@silasmueller.de>
To: Arthur Rasmusson <arthur@vgpu.io>, Danilo Krummrich <dakr@kernel.org>
Cc: "alex@shazbot.org" <alex@shazbot.org>, "jgg@nvidia.com" <jgg@nvidia.com>,
	"kevin.tian@intel.com" <kevin.tian@intel.com>,
	"kwankhede@nvidia.com" <kwankhede@nvidia.com>,
	"acourbot@nvidia.com" <acourbot@nvidia.com>,
	"airlied@redhat.com" <airlied@redhat.com>,
	"simona.vetter@ffwll.ch" <simona.vetter@ffwll.ch>,
	"aliceryhl@google.com" <aliceryhl@google.com>,
	"lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
	"bhelgaas@google.com" <bhelgaas@google.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"nova-gpu@lists.linux.dev" <nova-gpu@lists.linux.dev>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
	"nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Message-ID: <1725902202.211188.1798014227305@webmail.strato.de>
In-Reply-To: <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io>
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
 <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
 <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA
 GPUs
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.46.154
X-Originating-Port: 48890
X-Originating-Client: open-xchange-appsuite

Hi Arthur, Hi Danilo,

@Arthur I briefly reviewed your work, and agree that there must be a
way to virtualize GPUs when the hardware is capable to do so, no matter
the fact that there is no support in the product description.

The approach to emulate the GSP for a full guest without driver
modification is also the right path in my opinion. But I am not sure if
such a thing should happen in kernelspace.

I implemented this approach using vfio-user-rs as a userspace device
that emulates PCI and GSP to utilize the GPU in guest environments. This
works with nvidia-open, nouveau and Windows guests. For nova and
nvdriver I just tested if the driver initializes, which it does.
Research prototype Leandro VFIO: https://github.com/silasmue/Caraxes
[AI coded prototype]

Most of this does not need kernel code. For example a short CUDA launch
takes about 9us in the guest and 7us on bare-metal which is totally
acceptable. If the kernel gets extended to support such use cases I
think it should be a small interface that provides what userspace cannot
do very well:

 - fixed VRAM and time-slices for processes (mostly VMs)
 - GPU pagetable updates that are checked by the kernel, not safe in
   userspace with CAP_SYS_ADMIN
 - GPU page faults delivered to the process that owns the channel, this
   may give us real UVM in VMs which vGPU only supports 1:1 (one GPU or
   MIG instance per VM)
 - GPU interrupts passed directly to the VM

For full SR-IOV capable devices this may not be necessary because the VF
can handle most of that. If it works only partly, the VF could sit
behind this interface and give vfio-user a point to interact with the
card directly, comparable to KVM.

I will create a PoC for the nvidia-open driver at some point, if this
works it could be a suitable approach for nova as well.

Best regards,

Silas
