Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.238.129.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632072;
	b=GVbeHQduqweinf/REAW38355JE+bFnpmulzihKRrmfwFAFrLp/xiEA8QqLPNxnET78za
	 IysQSCCumGEqgY32uMubfY0qZi0y6yMZbywPlwfuXK4AzyIOQJ7GpmayGD4up4zTvK3JC
	 QWuXdsvl1r8Y64yWvu4OfdOGLKOerePcUs5FadsBkZrbRLOpACAauwHrpYYT8AYFHRJm9
	 GdyUmCdIIJM5yOOjS3oUw2OsJlAvxrSAZnwTrAHGiBFVF7Qdrx3BoV9QCpGGZIX4Wa3fb
	 q4G2Js0hB7rJkeZvLdOdc9Ht3PWao0DSeRgiroskJeMW5LHORmUKBNMPzw8kWrUvgWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632072;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aYD54pIs7igQIdg7QlA1JUSFc/CIfMrgI2wlLj434GM=;
	b=FjYncZbD5xHfkU22koryucUd1MECeZ77NWt6zc4mdgLjbjdi/hd1g9KkKlt7DWk7DBd2
	 ITHe40l5tLRj2IbUAZmLAlxTfPNDRJmbRZrLWFGKslg1IJdp7OhXzmid9Pj5bGnYxPD+L
	 exJ4lXKgn0/LUyILgjurEBK8siJJ1Wd6pjlEIZBLYKL7hc9tot7WqgG5vhGMstfiVV5hZ
	 ooe9j0EtcVVOaHH+qZrTcjxRXLxn5N/Amh148quGCbBPMjO5wDAISLMY/U6eZIr8sbGhD
	 gwMxwh2ydF0kHWe7ak7VNoUTPfDaqkfvlqGif+k9V/QaZoI5WjzagTIxcO7L/9Iz2Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schinagl.nl;
	spf=pass smtp.mailfrom=schinagl.nl;
	dkim=fail reason="signature verification failed" header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=KAXvIXhb;
	arc=none smtp.remote-ip=185.238.129.13
Received: from 7of9.schinagl.nl (7of9.schinagl.nl [185.238.129.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFF0606A335
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 12:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CFF0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=KAXvIXhb
Received: from localhost (7of9.are-b.org [127.0.0.1])
	by 7of9.schinagl.nl (Postfix) with ESMTP id 713CE22DFA8D;
	Wed, 30 Dec 2026 13:01:09 +0100 (CET)
X-Virus-Scanned: amavisd-new at schinagl.nl
Received: from 7of9.schinagl.nl ([127.0.0.1])
	by localhost (7of9.schinagl.nl [127.0.0.1]) (amavisd-new, port 10026)
	with LMTP id oyGPflj9GHMu; Wed, 30 Dec 2026 13:01:08 +0100 (CET)
Received: from dovecot.schinagl.nl (riley.are-b.org [10.2.12.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "dovecot.schinagl.nl", Issuer "dovecot.schinagl.nl" (not verified))
	by 7of9.schinagl.nl (Postfix) with ESMTPSA id 4C0BD22DFA8A;
	Wed, 30 Dec 2026 13:01:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schinagl.nl; s=mail-9296dc5e;
	t=1798632068;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G2oKKQNrvQ8rktGIaGS9SXuOmiwTvlXK3XJvqpQe+tc=;
	b=KAXvIXhbj8v2R5OTdjPnGETKrpKAyXYp1i6JiF5d7pE/xh3lNNS6Yo5W7nyHLy/zpUgYFk
	rZIvETG5rmDgOGOqf27G3tLveTdZ1/GyLcSH6khga8Gw8JLCggrqxkfo+k9srH6J53VdAD
	s6h1CxCo7OnEan8tq8qvceU3umHMaFQoF4aoWCFmMFcy2FkC7AFDUdf5Rn6MjfRE7pPoHj
	r+Ow+8zp0O9zMeF2eOpZlG8N9CUZ4peSq1OJPIFMGWrF71lm6GUFdxcZ1aaHsj20k4MtJn
	ZxuLgb0uA1vG9T+VXAMNc6BwGTym3Jhi6f8EaUm06gMSJDWffq/q696MtbHmPA==
Message-ID: <9c9fd233-4d77-451a-bf2e-6b7391c5f32d@schinagl.nl>
Date: Wed, 30 Dec 2026 13:01:07 +0100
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
Subject: Re: [PATCH v2] PCI/PM: Restore bridge bus numbers before platform
 power-up
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org
References: <20261230114054.18269-1-oliver+list@schinagl.nl>
 <sashiko-outbox-292776@kernel.org>
Content-Language: nl, en-US
From: Olliver Schinagl <oliver+list@schinagl.nl>
In-Reply-To: <sashiko-outbox-292776@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Thank you Sashiko,

I've prepared a v3 already and will send it out with your suggestions if=20
nobody else responds with review comments tomorrow.

Olliver

On 12/30/26 12:50, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI/PM: pci_pm_restore_busnrs() unused when CONFIG_PM=3Dy an=
d
>    CONFIG_SUSPEND=3Dn
> --
>=20
> commit 33b1a81ae345b176fb054877540617e68eeb5563
> Author: Oliver Schinagl<oliver+list@schinagl.nl>
>=20
> PCI/PM: Restore bridge bus numbers before platform power-up
>=20
> This commit adds pci_pm_restore_busnrs() and calls it from
> pci_pm_resume_noirq() to restore a PCI bridge's saved bus number regist=
er
> before platform power-up on system resume.
>=20
>> diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
>> index 2748ca22e9cf2..661db237baed7 100644
>> --- a/drivers/pci/pci-driver.c
>> +++ b/drivers/pci/pci-driver.c
>> @@ -614,6 +614,27 @@ static void pci_pm_default_resume(struct pci_dev =
*pci_dev)
>>   	pci_enable_wake(pci_dev, PCI_D0, false);
>>   }
>>  =20
>> +/*
>> + * Firmware power-up methods may access devices below a bridge, which=
 they
>> + * find through its bus numbers, so put those back before powering it=
 up.
>> + */
>> +static void pci_pm_restore_busnrs(struct pci_dev *pci_dev)
>> +{
>> +	u32 saved, val;
>> +
>> +	if (pci_dev->hdr_type !=3D PCI_HEADER_TYPE_BRIDGE || !pci_dev->state=
_saved)
>> +		return;
>> +
>> +	/* No power yet, pci_restore_state() restores it after power-up */
>> +	if (pci_dev->current_state =3D=3D PCI_D3cold)
>> +		return;
>> +
>> +	saved =3D pci_dev->saved_config_space[PCI_PRIMARY_BUS / 4];
>> +	pci_read_config_dword(pci_dev, PCI_PRIMARY_BUS, &val);
>> +	if (val !=3D saved && !PCI_POSSIBLE_ERROR(val))
>> +		pci_write_config_dword(pci_dev, PCI_PRIMARY_BUS, saved);
>> +}
> [Severity: Medium]
> Will pci_pm_restore_busnrs() trigger a -Wunused-function warning when
> CONFIG_PM=3Dy and CONFIG_SUSPEND=3Dn?
>=20
> pci_pm_restore_busnrs() is defined inside #ifdef CONFIG_PM, while its o=
nly
> caller, pci_pm_resume_noirq(), is inside #ifdef CONFIG_SUSPEND.  With
> CONFIG_WERROR=3Dy this fails the build.  Moving pci_pm_restore_busnrs()=
 inside
> #ifdef CONFIG_SUSPEND alongside pcie_pme_root_status_cleanup() would av=
oid
> this.
>=20
> -- Sashiko AI review =C2=B7 https://sashiko.dev/#/=20
> patchset/20261230114054.18269-1-oliver+list@schinagl.nl?part=3D1
>=20

