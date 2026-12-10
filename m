Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914639;
	b=aE4DuwUtD196NmF2ZVohoMueTfBgN9GIhahT2Jb5ENYN7mdF3JV6anuambI4cdDjqsae
	 s+7Xfxer0YY6nIsvqam6AQBfHeweviisZprU6U0FAZ4I/LruRTgVpUyKI/72ugHQ/7tUH
	 ORhI3GluIXZbGI+FpU33HD1peFDa5/8PKFmqyxiqXLaExlgB6qanj8J7qpMCLEGg2ns0s
	 8eNDw8uT0i1vY9aW1h6Xq9lZIGqtmR8XQi9NkgHb3qK6cmJdO5/9MhimGOuFdx7BdklWJ
	 tg38ZKscjX6GzOghhzvaDTpQAwpMsO5p4wDz/B+3l0tSOEgxmDlFCstj3Cgt0LMukhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+obB8vyL72h4HG2qEAXA1vcXusCTus7zZjrbwHzgVtU=;
	b=JIANKc8MqfRTpDqRs7PXwhX3ao701Fh39+kwC/H8/LHdXEXJ6QzZV0zXIVXyI4j8iuOk
	 Y4rXrN6IyFBWX+MkxHDKUEKF04a1AuuRHRtOyfWLCQUU6Qy10A+jFEqA3LiTM5cSZMeqL
	 Cgh9kdw4JUAiNfFQh06OijnFlYkfb1W/mGwITCiU7kOfx8wXPiXGwQCcP4y7rMxCt1dP4
	 EbgX4xCYZHyFpc/1iu5xi3zqIwK+GZVYEfeQprc88SKur9ME4Q8QRl0DLfSW8FuahSG7a
	 75FQtQfHD7pRhi1ebDOGJxVpMbFteq0Gs/HvS9bc5PlVGp0IlbkY1INh3c2EXxQKokA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atZESk0f;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C179B606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 14:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C179B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atZESk0f
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f20b304c0so212555385a.3
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 06:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914638; x=1797519438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+obB8vyL72h4HG2qEAXA1vcXusCTus7zZjrbwHzgVtU=;
        b=atZESk0fXXpVFY6O2I9cddCynQdZwOV+fg2laycqVC6TZOdKgVtXuFPiRCKe6ZzVaG
         /Q0M64up0fahcuJtngkmUm1P++HnP2KB0eC93T/90v7KvGNGV9Aj4pkwEBz5r+qBwed/
         YWmt72lzPtXQ3xvxSsjkIyGhQF2iaAZDM1iJRxpqzvUAxA08wChl2o+2i84NRxBFzAwa
         3r880aJ041jC7ZlDq7q4hCg+514AJChTZVk9IXcZLZRous9LDjK2ewIwRZp1GjT6WzEL
         fzhJ654p1JHydG/NprbWXwrerbD05Y02ssyglrUHrmG8HZ6uFTIlIN1bTXVB0pUTKxHh
         81Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914638; x=1797519438;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+obB8vyL72h4HG2qEAXA1vcXusCTus7zZjrbwHzgVtU=;
        b=Tj2mQpsHV4EsxsO1CD3AOfM7yyTtKe6CaPX9YTrHrGXr9ETIoC2fyQHPq6jjl3uc7p
         dE/5h+0EakKvNwctJ5EO00lahlTeYzxy76COlzy007TlJVEpmTTz3fE16bH1zbdpcfmf
         jDCmVJnR7JbaxgvX49oBp6UPTpNfX9R021VvPENPHgve6XE7A+euk+LNnyemg+n0TKqk
         M1fS22iezFpfXZj90wt7Ca5d7BwAo5yUD1I0AHZ8sSO50EE5yIZgYUghQCOnmpwLqgIb
         k+OAT+a06n1VJ2Z8Z+Xu+PxDH3gxW47d8EgxCXotjHUtucL7d+MocpFRwVnkz8C4JpbR
         p//g==
X-Forwarded-Encrypted: i=1; AL+hErExX6iSaKq6TPL14JXA4olSityBYnFya6/2AqzhF2DyYQQtPwttOo4XeyGnPLAFdJ87/dcHy79iIl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQivq7KVhZGjKK926kw6V3/FopFPw7mqSM7loQ7V7Kb95OIDuS
	4tvORwZWZ1/Sp53G8Zi1hhP2jAnFzTC27AvWXogO3ukyNUEUYqekBE/n
X-Gm-Gg: AZFdTZfsa7ojNAFLxihlGfwokV0BvBHnu8aliuwln3ttZc0Obtx+sxGwj0QL1o+3V84
	mIVv+wxARxV7CrWja2W2V7rToxPUB04ne24RoBflCx01lCLX3skIfXLaLM8BFhNhKPV7/S4GJj5
	Ihe5Y8qaDk+mkQT6vcUqt75UvjpDgikonj3qjxrrpEU09uYmASKq3izKQGsswhBvEMkVOgfl8XD
	Z8YbrAKbDyJcntzVLtOUdOkXon7BuQFir79miVfkwaqdnheXS2K1hJ7wuA6ZUzE+y+PxcgnnqDg
	J0nnpSv72mppqcwnqSq38AKa0becpzuNas5HZz8kMfmFk0WWkU8M/Mh82pPjWhlHV4Cs+Pjo59S
	Gn9IT5MG0o1aQkfHe0/CVOCO6y6HTMljzwSoUXMU0PDOpXJo4CclSErI6RKLCA8uUgrMPQpekcY
	5h2qzpE4a1vEJrZtGXhWXJjNiaLid7VnW7t4JWqXNrY9VQBBW5+0CY4iUJo9bxpdbnDg30rxknc
	KBY5mwX0Q6gfLqqkh7DRA1G3R3qyfw/5ZZ1flwNmO5PVVjlCyRTLIss+KE7UJFnTWxyc8k6kst+
	QQYz0pa3w//rnXiTyr8VgsWimIu2TcYybVZe+fOIMLIni2yfZjTPyda5mIbLSDMobHTzxpgf6LW
	aiuzKm6AMJz1ZlY6EMsoW0EU8dgpWNdzOuoYlcxod/SB0qVuK8dbM4bKUod4nX6KsypBngqYxS3
	vM5hCA/DMkjtTXH5FsNm9BkxRGUg==
X-Received: by 2002:a05:620a:3944:b0:949:7069:3f9f with SMTP id af79cd13be357-94ac2f69f13mr1078772885a.41.1796914637764;
        Thu, 10 Dec 2026 06:57:17 -0800 (PST)
Received: from zeppelin-x.sky.internal (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac451f62asm453532785a.42.2026.12.10.06.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:57:17 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	kwilczynski@kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: dwc: Skip the empty CFG1 window for a two-bus ECAM range
Date: Thu, 10 Dec 2026 09:57:14 -0500
Message-ID: <20261210145714.321146-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179689208438.82809.4293595299959570042.b4-reply@b4>
References: <179689208438.82809.4293595299959570042.b4-reply@b4>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Mani,

On Thu, Dec 10, 2026, Manivannan Sadhasivam wrote:
> Code change looks good to me. But you really need to send the patch inline, not
> as an attachment.

Thank you for the review, and sorry for the attachments: the earlier
versions went out from a web mail client. v3 follows inline, sent with
git send-email.

> These Assisted-by tags are no longer relevant, drop them.

Dropped in v3. The code is unchanged.

Thanks,
Felipe
