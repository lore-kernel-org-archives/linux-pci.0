Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172046;
	b=uJpJRt3U0rlwnOq5fbwTLyagjFpC9jCI31Up3cKB6dVzoqKBi6CU9PRVfuS7coe3RBhY
	 SHhsOrRTh5e//EcwdzCqNz1iyJiYHzsdMTW8BiC9ZdMZ5plWE553zDuuHk7i1sthGJBwI
	 +YGW1s5npKEk2F40V+U+NZnpYEniGeH5RtRlo1gvXPvc67g7ordSUbMO6JWRq9m+m++Tn
	 55MjYUTUUHMWpo592tA11v1osXxyNOfHsVh0iEHU57n79QtONHKagvHqZk2UUfKvb5JPZ
	 1oIiyN6X9SislzqCPqIVx7CdMPaV4Q6PP1q8YkQLVJPkf5VJHXtPTp5SKZtGOI9GVXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172046;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=b1Z+Yh/UyIX+Nz/ZfEVlX0fWWhcg05Z9I4A1ldw9nu0=;
	b=nfgUEmYXb10dRe64DTss66XPIRmuYmZHQMIr5dkiOmXw+XVCYjqxsvNU+AFquQFXeWK0
	 j/YMDIkb2YNYwMh0vvgTHoqX9gOs/m5CEKiGhCSMS1gspwvm4ncSpVaIB63KkANLpp69/
	 HN+j3U6DSgfylruDDVTW9QpXct/iVH7YwjrQHr3iUc+fRWrApeqyyTDfVnDjF8GkELlpO
	 ayGgp7Zy5+LeGo3zzzs2iZQGntvBLH3+qS/jZt0ASLUDUgLYoQ8heiyqAhdoyQgYBluou
	 md1eSXlcU5X/QSy3l+ginSsSI/TS3SU//qllvoMBo+Oj9Uw/i9fmZfi2zsSZ2hYwJUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPOdAvkh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF945606A32D;
	Wed,  2 Dec 2026 00:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPOdAvkh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8D611F00896;
	Wed,  2 Dec 2026 00:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796172046;
	bh=b1Z+Yh/UyIX+Nz/ZfEVlX0fWWhcg05Z9I4A1ldw9nu0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KPOdAvkhQXO0WJyfuokFSkmpONrLbDoaHROBKQ5u+2AZ9D0rQ1lk5YVaCQCsW+Sx+
	 sCxJNHezKs+lAycO/nF6pO8N1GHLayZhgYXBGiCeImQOibIu7vMX9+1ehMKU+kM5hS
	 JDrWGigVDAh3DTVtNrKjkwF0wsvGIkNWGT/WoY4T+NSMcK8TBKti1ufOO4BD4WuCYw
	 BcD8kKB1HJn4d3Tiv4Oi8b63Vhmpv9aMWOHWFadG868N0W69FQFSFTWM+JWxEbaWUG
	 qtzBsi+v85O+zGKxpbWY56G9LQwjLCnlgI6NSCQSgRNCJIJpMFevlW1+biA0D4fvTl
	 7/G/sRhnFyLOw==
Date: Wed, 2 Dec 2026 00:40:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rama Krishna Katta <ramakrishna.katta@arm.com>
Cc: mj@ucw.cz, linux-pci@vger.kernel.org, linux-cxl@vger.kernel.org
Subject: Re: [PATCH pciutils] lspci: Avoid fetching DOE mailbox registers
Message-ID: <20261202004042.06b2dc40@jic23-hlaptop>
In-Reply-To: <20261129212557.3580322-1-ramakrishna.katta@arm.com>
References: <20261129212557.3580322-1-ramakrishna.katta@arm.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 29 Nov 2026 21:25:57 +0000
Rama Krishna Katta <ramakrishna.katta@arm.com> wrote:

> The DOE extended capability decoder fetches 0x14 bytes starting
> at PCI_DOE_CAP, which includes the DOE Write Data Mailbox and
> Read Data Mailbox registers.
> 
> Reading the Read Data Mailbox while Data Object Ready is clear
> can set the DOE Error bit and interfere with subsequent
> kernel-managed DOE transactions.
> 
> Reduce the fetch length from 0x14 to 0x0c to cover only the
> DOE Capability, Control and Status registers.
> 
> This preserves the existing lspci output while avoiding
> unnecessary accesses to the DOE mailbox registers.
> 
> Signed-off-by: Rama Krishna Katta <ramakrishna.katta@arm.com>

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
>  ls-ecaps.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/ls-ecaps.c b/ls-ecaps.c
> index 0908bb9..02951d5 100644
> --- a/ls-ecaps.c
> +++ b/ls-ecaps.c
> @@ -1669,7 +1669,7 @@ cap_doe(struct device *d, int where)
>    if (verbose < 2)
>      return;
>  
> -  if (!config_fetch(d, where + PCI_DOE_CAP, 0x14))
> +  if (!config_fetch(d, where + PCI_DOE_CAP, 0x0c))
>      {
>        printf("\t\t<unreadable>\n");
>        return;

