Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169994;
	b=bC/unedLwOVQ2TH5tVrJtd4QYZa4U05d1JJNPFCS/2X6g9HLF9v1mW/mELvltbY0GgQh
	 8UOhNh7++sQhDkhjAQUlI8BqjMshn3WY5DnmZmmGtV/pBdHxlQDyhzG0NF/qSXptfUUf0
	 sGAAUecjaXG0zrU5O3O4gucrYYQ3R5gVCxxTuExKRblQJWSrb4nDCW9bmZNKo9WxEdAAg
	 wuJtwmuFuJzM9n8CBQo20lqrgKLQ4PCN9rRQ+nXPA11soETaQtSZuaUsDHqqKOzpMKz5E
	 iD8RNQpc+69atI6tvLSQYH+df9chsPyrZy2XXfIayBPW6tVlQ3nxJpF21cfRTE26xrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
	b=CKtW5dBbjPivHs7e2TU4t5tUKh87SjnNUqWsDQ2cE8Hrk5/jwTANgO1wFAggLbhTxg9G
	 0Fw8gRurz0gV+yE+o7L6jMUtAgZldMyUq12C+Ks2MCOrkyNLFlyex+7zG0TfNSLmK2BgC
	 QpjeInj794pce75kHKR9DVp8HVjbtS/lRyNNnzsH0KtHRP4b6/3vVBkaOw1V8PvPGzMEW
	 9uBgJlmc8hnRkW71roYd6PCHyLRzYb+V92KgaoAB1OISK+Sb5/bCIEHz1FhfcmahQcD6t
	 SGoeCgTRoyqf+i37FETfrRwNUj/z00g5FKxhWTlfiVaPeSdigjshf3W/HXKLYECFMcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qTH+FI65;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A399A606A323
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 00:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A399A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qTH+FI65
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c51bf011392so882791266b.3
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 16:06:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796169992; cv=none;
        d=google.com; s=arc-20260327;
        b=GQOEmcF8lYYwkBTF4qlmkLna1haKSzCYe0zisAYX4njFx42iH58RFnUSe+jT72mCjU
         waVi99jSF8X1O8M6RiZe37pcZD5dbXXetyEf0tniHl9TNagXEf/EbQyaYNCuD3U/gzhR
         ojnEy9YdpSgYOJZBeEPOchyveBb1bDPpEX+Cpt0ZgW7/Nif0mXypg/nYS2dX08cCqqAs
         3v2AJbo5tRB7ZAJNTFjmZAmRsSS0flY0hgwbyWiXTT0FPuAenEt9tqFR8XUiRPNEpnsP
         RCiZGV8VtWhfEwlD5DumfHFwadx3QYaKSso8YqXepJ8l5fvpV5f5rrCwloQwkzaJx7YM
         m0jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
        fh=iNkKrusbRVVT+foZVN1qRQpOssfF7ndsniuWn2gXE3Y=;
        b=NxjcHc4F3EWM2gIAwlnCsLovF0eE2H/KNlfoc3SrijXTkgWJjtawB2yfrGRN00nzyk
         6194FcCK4sqR63DZ2ltN1wk+jVHTP4pvrkLX5McJuEkJjDVLkKM/KqaiZtUlCpZxm/RX
         dXPnXmp/ZKIHtqMydTYHO3n6r98S9yOrYFyn1Op4DwFovBF1HBmcDQGLoTP9VKfsnLIw
         ayV04us+9Z1H43k7ItiX+wzjLYOMH9oupE58U5jzhdGy7qOc6J3C4YxYQ7WOx08lHWIF
         h6GGASlwvE6EM2QzokQroEbAV+mIRFmETRMdFJvtRoyKDX4yj1GsYwfqJoT7SwDpr1RN
         RXZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796169992; x=1796774792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
        b=qTH+FI65d7gXWXG5o77kQGv563LtrJNIdlvTeAXabzyAawefdBvFWDaDX/q/7/nJDm
         tNlWzcOdMKaqfKq/mesX4l6fbs0uxh59FZHae88a+RiKfyoOqVAr5FAgxlUbBBExFLSD
         9ZWKdmRRkH/B9CQTCIopMsMrzWdmuWNTbd4z2eBGWluuKbu/DaT1gEYdZwb7tcotoH3Z
         AJ6namjx00MmnG6sw9VL765ehSfnGgJNVGTSg2c8ckyT8ou9ZyOHwoAsAvYrVeKJ1HaX
         qoVWohP+Ff+g7/vFHqasZeZGXcxNRuaCcssKLvkaM5MZitZS6cVxUkrtDml6nUDp+1/I
         UveA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169992; x=1796774792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh1jlEVoFk954ZvbgZt4JkHDaChH8q9wjEVPspmmFpI=;
        b=LI06K3vhxHeNxsICDLMB+QLKyqLwrEr8wdzCKylzQO8JQGQKlHPo3AUy6D+j4mdAJi
         M9q5ZC2AO+M3NAViNxm9pG4Vnugw75sHU8Yni2+qZJJFSzDFyP8jbS2w2iC+8y+xLW/8
         cm/Tg4QCGuzm6cngXG4rL5uhSEDVs6fAYODOSedU8BCkn6Z2PrVi0kLENX07Yj1DLjUi
         8L6QvG9+tk4JKZM4sXrHKnOD8pnYG1AKoQ3PxabPHf0BI6RZaLZCihZLXCOR2abf59aa
         opEEgNTteAP5pP/ToPxJ3/Vb4FGEYlMAwh1NKKKbvmHJamA6jgl1UP9eQ7SsS5FQiCmq
         6csw==
X-Forwarded-Encrypted: i=1; AL+hErFxB2QPIY9Gs16tLzTgoD4s5F0Shxj98/nyu5yof9NVfqo737uRTvy+PnMuXwEkFBy1RbhnjAbSpDw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OK8Iu/OY4Y7i1CuoNR38ESHf9mZwae9C3jTZmiOVBoV+dRxAy
	zYFwQLEpa1EEHIqF+lLsVpv5fU09l5BRpdu3dZHvt3V8hmr73AsitNld4dqCXfQ2gC8mYfMttXS
	/OkCFQceY2LMN/XX5B7h2oXhBxph6IkEI33pAjgsr
X-Gm-Gg: AZFdTZcT4fWydWolnsaSORBoVPG3NjAg3IixaclxT/nwJgKCdxtljOkajzddAIJOfY1
	8gwB9ZanpUcPvUBJUwLjcNfRhFLOs92ZmSFiswiIDhuaSRBSXamgZ7CuUXMtFjEVT/iPp4pY/lw
	+RtKj19qrlui2jdla2LxHDublglClh5oebgVcVn1XHDE28F8rq/S6GklizrA0TdxZ8mRk8AAgPZ
	x756B+EEOSUqh5Ve0+6JZMNeHTWFiLwXYq/O/Obr67rgfO0TL5ybeWoIZ93OnnDProL8bq1NaUY
	tNAr/i9W9LQO78c2KOG1yCnjqSnmNG6qQ0ANn7EXrKy1B6v9tdJB+6kPYuznzTNdwh4npJ2k0qY
	FIvmOJ26LBgGym21hk1RJR9gyYQ1kffppZOAPehI=
X-Received: by 2002:a17:907:9903:b0:c49:cdc8:10cf with SMTP id
 a640c23a62f3a-c513ac754cbmr2274476766b.40.1796169991523; Tue, 01 Dec 2026
 16:06:31 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120002311.394649-1-digonzal@google.com> <aw2I5deMbjmUbs2G@google.com>
 <20261130200022.GX114472@nvidia.com>
In-Reply-To: <20261130200022.GX114472@nvidia.com>
From: David Matlack <dmatlack@google.com>
Date: Tue, 1 Dec 2026 16:06:04 -0800
X-Gm-Features: Aa3M54oLDgGjSVsIHIumB7EkTnOSv0f9EaAhyIF8NFDns8fCdOyGMiCCq-TbpgU
Message-ID: <CALzav=fu3gb+rZvFR3vUxL2+OTS=U-AKMPytwUg9i9qh9WD5Hw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] PCI/ATS: Disable ATS when ACS TB is set upstream
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Pranjal Shrivastava <praan@google.com>, Danny Gonzalez <digonzal@google.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Nicolin Chen <nicolinc@nvidia.com>, Lu Baolu <baolu.lu@linux.intel.com>, 
	Kevin Tian <kevin.tian@intel.com>, decot@google.com, sheenamo@google.com, 
	linux-pci@vger.kernel.org, iommu@lists.linux.dev, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, skhawaja@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:00=E2=80=AFPM Jason Gunthorpe <jgg@nvidia.com> w=
rote:
>
> On Mon, Nov 30, 2026 at 02:32:05PM +0000, Pranjal Shrivastava wrote:
> > On Fri, Nov 20, 2026 at 12:23:09AM +0000, Danny Gonzalez wrote:
> >
> > Hi Danny,
> >
> > > This series disables ATS on endpoints when an upstream bridge has ACS
> > > Translation Blocking (PCI_ACS_TB) enabled, preventing ACS Violations =
on
> > > translated DMA requests.
> > >
> >
> > +David, Sami
> >
> > I'd like to discuss a tangential problem here.
> >
> > AFAIU, today nothing checks the upstream ports' TB before enabling ATS,
> > so once TB is set, every Translation Request and Translated TLP from th=
e
> > endpoint is blocked as an ACS Violation. TB can legitimately be set by
> > firmware or by "pci=3Dconfig_acs=3D" in the current kernel, hence ATS
> > enablement has to respect it regardless, and I agree with checking it.
> >
> > However, a case where we kexec (not Live Update) into a new kernel look=
s
> > like a separate problem though: the previous kernel set TB (e.g. it
> > booted with pci=3Dnoats, which makes pci_std_enable_acs() set it),
> > and since pci_enable_acs() keeps existing bits, the next kernel inherit=
s
> > it and can't tell it apart from a firmware setting. I don't think a
> > plain (non Live Update) kexec should hand its ACS policy to the next
> > kernel.
> >
> > I'm wondering it the outgoing kernel should restore the ACS control it
> > found at boot when shutting down for kexec? That might need
> > pci_enable_acs() to remember the value it found, but then the next
> > kernel would start from the firmware's settings, as on a cold boot.
>
> I think kexec without live update is fine to consider the predecessor
> kernel "firwmare" and inherent the ACS settings.. This seems so niche
> I wouldn't invest any code in trying to do anything about it at least.

I agree with Jason. I think it's ok inherit settings across a kexec
when there isn't a specific override like pci=3Dnoats.
