Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306656;
	b=dQ2QMbqTYnKtvRREowshqzOfD7PdMZtkeIryjtVuXk1Vr1Tz3nMHSHvW5EvLeJoyOuua
	 uc7q1n08NYML7uiDlUJAurHQ5yoaUKYpCCpHIO0Nb58Rb6iGymU3jvQyJ/JGzA3s8Jwr6
	 bi+BHNpySZ7CR/oWFN0303Q3M5COZElnbA99/42BqxGCR32CxHP9gbkGvKsJo0Ug1ADDs
	 kl6RGApE58MNF4+89zmPuih+qFQHa6c3WCkwm0mPGvAIVwyFs2CyCKPXg51neGJNyMp9r
	 nJ3STRR3h06m1pHqc3A74vKm3FTBxTIUbGN9qiNk4FDVzS+LdcWeMNxFxhMOTR16hzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306656;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dJgbSjWTSOuEgFe1oKoNe+6Olh3Y0mlaxduqpT4pQuQ=;
	b=eYZ8O/Ti2wwplcYwIxdTJ280XIqlZb6xTV6qdAkIdfazqtoNTVbMD76BqjoPYjqLuuJX
	 769B9ohOzC3ZT3mrnmOt38eG+9xFiBLuofsuOH+qD7XHPfPDt4uAbKLpFg/FtGZtRniVo
	 OgTmSqiczaaW29o1KtWUYhdSwWvrPY5tvChltl72wiFcETrADN99VdQ27Avf+kJX1yjpR
	 2mNdg1N50DxavyrLLeEmofRdYfro5ptRB1qAG7wjjv2HJaid8gcXXgN2jbIenU6s9Q/HV
	 +viU8yWYjHCrMtaJkrDsKfDz+ubCH2G8pDVq+Vlg795yP/C0VGilSIV8HN87ObKGIdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBIDVUzT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D91606A322;
	Thu,  3 Dec 2026 14:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBIDVUzT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7185B1F000C1;
	Thu,  3 Dec 2026 14:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306655;
	bh=dJgbSjWTSOuEgFe1oKoNe+6Olh3Y0mlaxduqpT4pQuQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mBIDVUzTvYU+PhwvHbpqBhjFhXun73vLbBNonHHBZPZvE3+siiwLnx21yewQGUj2N
	 5y4J3gHhZN1RwZ9gSrvev05ipw8p9QYp6ouZGnASLbvFR59k28zHhGOmrVz6GI/qnN
	 UmPqKn5jBLvDxCMO3SE4dXJrNEVKv2mF5Vlc3uIGqVla0NNH2c3Vr6z/plaHv+W9Nw
	 DvUuynq0O8e+Yq+PIBHG6LWU23nqZO26pMBk07bsYMU5vvXNFUcHRSinhfbbej750G
	 SNpBbuD7c5bxwR5s+dUk7MMs7QEwqZM2KMSVsqF6QaoO8J7AAH576BW8nxnYxOAZXF
	 fWu4BdnJtX7aQ==
Message-ID: <sashiko-outbox-247916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 17/22] ACPI: APEI: GHES: move vendor record helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ahmed Tiba" <ahmed.tiba@arm.com>
Cc: linux-cxl@vger.kernel.org, linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-17-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
 <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-17-157aac88560b@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 14:04:15 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ACPI: APEI: missing linux/export.h include in ghes_cper.c for
  EXPORT_SYMBOL_GPL
--

commit 32967a6148c7a2f76c7f1365d96d8c3c508d73ce
Author: Ahmed Tiba <ahmed.tiba@arm.com>

ACPI: APEI: GHES: move vendor record helpers

This commit moves the vendor record notifier helpers and deferred work
handler from ghes.c into ghes_cper.c so they can be shared with future
DT-based providers.

> diff --git a/drivers/acpi/apei/ghes_cper.c b/drivers/acpi/apei/ghes_cper.c
> index a3c0cf0448186..20826d9fb13ee 100644
> --- a/drivers/acpi/apei/ghes_cper.c
> +++ b/drivers/acpi/apei/ghes_cper.c
> @@ -18,6 +18,7 @@
>  #include <linux/kernel.h>
>  #include <linux/math64.h>
>  #include <linux/mm.h>
> +#include <linux/notifier.h>
>  #include <linux/ratelimit.h>
>  #include <linux/rcupdate.h>
>  #include <linux/sched/clock.h>

[ ... ]

> @@ -281,6 +282,74 @@ void ghes_clear_estatus(struct ghes *ghes,
>  		ghes_ack_error(ghes->generic_v2);
>  }
> =20
> +static BLOCKING_NOTIFIER_HEAD(vendor_record_notify_list);
> +
> +int ghes_register_vendor_record_notifier(struct notifier_block *nb)
> +{
> +	return blocking_notifier_chain_register(&vendor_record_notify_list, nb);
> +}
> +EXPORT_SYMBOL_GPL(ghes_register_vendor_record_notifier);

[Severity: Low]
Should drivers/acpi/apei/ghes_cper.c also include <linux/export.h> now
that it uses EXPORT_SYMBOL_GPL()?  Without a direct include, make W=3D2
triggers a missing-include warning from scripts/misc-check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-topics-ahm=
tib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com?part=3D17
