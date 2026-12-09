Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810065;
	b=wcEBf1B1Xjl6ht13dVBYw7UzafzaGxObGo+YcI1xv5wDGshPBvKJO6+Nc1BESAUO2tqr
	 d8MIbu5tGDONEWJu/KZw40T087X2qs+e9QR9EeWR0ANH2MucEXPWUgLS65qWT3fFwJyJw
	 tstfktaWayhHo2eWVQ7vSl0ATq2L0FoSRPWCpjlFKjPZ6SPQWem3Y+JFLS0TDmxt352RY
	 MawTFav0DfI+/vICV8lRj8agDCvr8VabisV+ZWDTwULLqW0p6LaeQoRnQgKg7WlTuiEMp
	 N49PqzvaiI73UVPCy8+6gessgUSp9apA/kNoeelrsUnJmKSwfvijvXPDXuJBtg+FroA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810065;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=fPhPgHC7W6JdFxZouBeYGv9ZwALd2ffmj57PY1h18OtvmbpbHC4JXuLp6A34FyN9Cl0m
	 l64zpTFOgHyklIgexLFN+H9rG1DPdaUzELQEiucAzIxIxTRmywjte90jzvZ84dkpnDQa5
	 gBEZ7lxgERTB/krrTgIoOxoOxKhSV3OqN8OWwYt+OSDLChwV0j72k/RVY4Tq+aDKXUJZU
	 0XqgZAxVkX/LoCJJRf5DFM0K9iPcB4UHx966GwhzjELgXhwfARVTFLoN1IaT8kke5Xu1G
	 Vf04v/1A/BvcFNjgUnUVpXz/RZInR1TvXQMF5vo37jqYNKtat0+XLZZ5/LZF96PIW+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=KZY5Hh30;
	arc=none smtp.remote-ip=54.240.8.62
Received: from a8-62.smtp-out.amazonses.com (a8-62.smtp-out.amazonses.com [54.240.8.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B16606A31D
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 09:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=KZY5Hh30
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810064;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=KZY5Hh30cFXVJmcb0CGsCIzuUwxyw/rsDtkhZJu/Ekt8H5Ll5cBrcy2QrS4OFmkP
	hh1D6FClKYVSCPBDF2VsZ1NbQNi9nUILQ6FNgr8g2LvDL/NlRuAR5cvSSEt4hEQKcK8
	+teZLSmME3ZcldVUGc41hw3gSNOXY2NyIZ0K2+Vk=
From: Customer Billing <support@mslogicmx.net>
To: linux-pci@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8B?=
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
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a39c216-b495e96c-667c-4200-bf24-6ec2da010b38-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:54:24 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.62

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8C
