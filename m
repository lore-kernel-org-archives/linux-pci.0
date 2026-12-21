Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831555;
	b=wd9zYxD8UDmEMLJ2/u//4TfpRkTJmI8k7SMtqi5AOB+zeAXtlID54UjWkEsMUlOUMWKa
	 nyZapo8JVbR5Dfjrhu9rHJ4wh1iEfsZdWMmSCHqq8wt+hZJfyJmZXOoqkTLB7gUX720TK
	 flJaKQIySk/xL4nEEH7ENOaKtRB6Xd80w5zlVF99mxoU9pYRNbtc2PfQSOMWR4skpa8gi
	 aRB4wMbj0/FI81TDU7oZgXNY+tqlvi75nn9Ptk4ZPrBzQp7UIKSuUQ0Tum5U32VUKt/Z7
	 VVxrC6TqXBAGlN0G8I+5GYNSOHbhqsPzdW9ZJ4M2Kq4nKqWUFqfw70Qjzs/M6Vf5+uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
	b=at9ZEqXHWkMAYptao0a6DtkIb7hmxfymYSslxFzI3YU1ZUeUG8f3GL3vGEihx2nJ5VPw
	 MYn4DFQHX+Q9XgtaUtmKhENPFvyyHgwUdRlp32GTXNo9Up8fRtqdp/TyXgJ1YBkV0/Nym
	 7PsQSUYcnFL5OHWDXnv3NNTf/7VfqrHgJM8n0gKTFZhMP2gNnZE8Llqm73zwct5K5nMVT
	 bkpqmTS+ujwQnO4xdbbp9Pz9AOg8gpgnDBBKZsFZz/peVG26yEwPPq5NvAmI4b1192/JR
	 ef9Ak0rfMV1GSiE6m/MFvBQ53DL7jo3PO4U2QzbqBS0EAx1nRkbVyK+VGR/LZWgS4Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWlMcRwm;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D62606A336
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 05:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D62606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWlMcRwm
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-58050214aceso516120b6e.1
        for <linux-pci@vger.kernel.org>; Sun, 20 Dec 2026 21:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797831554; x=1798436354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
        b=JWlMcRwmQCMU2SP7zuzPXsY2ZcVR947RzXqXUONau6nrcuyLOG6BIrlhY+QYjTemRG
         +bZ0g7JHFudh6AwLjwhtv/5duWBzraZ3/S2wVvFaJmGf0r6iWtc00FVucBC/Mp1WM9id
         hx2cPw+Dan/XMSZebpD+m6oXhun0BkM6NL2fv+0Ngq7CgaGuoGTFZJGiwdLs5grA5mnd
         +VRugHKu1hI9WGrLa6/VyySg3XgKwKB02TWCEa+LJ8eJ8vbqJsVYylL53e5GrXPD7Skm
         vfZR21zWYPPZ4O+jmHa13z0ehFS/oU3NXTgINRqAOY439ztqYWUlsUaGACPTI2Hytyyo
         qoxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797831554; x=1798436354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
        b=nbqzU/C1tUKma+OOYiYj9Rful5SKUz7OdB5N4cEtaiOW93pfmZE5QI4ooVPPHLkP7X
         /x7OB6LtEmPiL7YwSNVrckmoDzW6rFyEAS4m8P2bd24rVVyl10VGvCPcJcJVXUDym/Lc
         Rd8xO/qs11QaA8jWWY6kffkBaKZtn1gGayVxZ/NKknkaT6gNJNlLaF9AyVbRU23Sjnol
         SpTNhCcZEjEiAx+qTOZQkn7j694mCvhmee2iaMOyimECmUzGcCXpJs/O5am4nA5Rcg4f
         QlGgselE+mYbDQz1R5JkUkCECLJ43lq99+298rNVn6l+e94DwowWrVcxuZzmdM8pTepW
         RemA==
X-Forwarded-Encrypted: i=1; AL+hErGj8Xog8Ly/LpboVulTkAzYiTduRNCLbbACAI3MMAd7+3B8OmhLVrneiclBrdjyr5IaGYPArklg8U0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg9GgSEG8wdKfJVR+TQO5CWGcwIdnwb5O2rijU7yOt4eWEElyC
	Bp/f6QVctyHtNS1D06KzVutJwM73nvoYHi9wMtZH0t3klpqqaUNmKfyB
X-Gm-Gg: AZFdTZcAnk2WF99gSrJcstzfQldy50pDUuwGTSCAao1sqha4XNMJ18QQkPi1aydckUu
	+j9wBO/GjB+Pk2fVv9rsryInzdzmuu9/M2W0IA+xZYMoXW7xXrWq7HQst9emyKkvHhdQxDEzCtB
	oJrP8On2mR/TxtsMSmrsHz7xk73P9+eUKI47azJW9ajlxXQlMU5SrypktIUctJcfmK8wGGvvMc4
	P+JWR2NInl6JnZnXeygDfIe7VihsF3m8BqBDVQvVgWuNigziKWw9d2juJU6CjerTMf8a0Tkpfr/
	aFhU1aOSf6sJsrr9wzRsRzcqkYBEN1UPwWEYYIFCzAcFkYpoZ1Fb7W+tEZGSto9x74drgv6h/F6
	ov+p8JFixGxaGbJDdl2XwuM3YlUErflt2nXTtKDWkQvv0lWC5ycq1a5fYZA0UGK0/DjlCv7P/yc
	sKzC1cp+Y3u7DfB9roiczXGAQctJ4OWNnXEdRPRtUHt2n6kS0aePWGfYQzJJ9TSMFgTg/oHQ4+M
	u2GFplKIFfSN7NI5TFURw3jHLTPGSh0UuUYGSN0mRs7bUhJjO13DhfsITEJ20wuTnUzXUgbWFyf
	kN39XnSPSAYypjMu3YZQu4YsZRFBFRx/VdS+KwqKbfX0fHRhTciDg3rnfR7fmMiUiTqw6dHJL/4
	Cvqg=
X-Received: by 2002:a05:6820:81ce:b0:715:21d1:b87 with SMTP id 006d021491bc7-72eb458058dmr3480930eaf.0.1797831554445;
        Sun, 20 Dec 2026 21:39:14 -0800 (PST)
Received: from [192.168.0.118] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm2263833eaf.8.2026.12.20.21.39.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:39:13 -0800 (PST)
Message-ID: <6e4fede9-c1a3-4159-83e7-9af130457e29@gmail.com>
Date: Sun, 20 Dec 2026 23:39:10 -0600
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
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
 Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Priyank Rathod <rathodpriyank@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
 <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
 <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Krishna,

On 12/20/26 9:29 PM, Krishna Chaitanya Chundru wrote:
> what is stopping us to clear root status with the help of quirk


Nothing -- that's what the quirk does. It clears Root Status from a 
DECLARE_PCI_FIXUP_RESUME for [1022:14ed]. pme_poll only came up because 
it was asked whether pme_poll would already clear it, and it doesn't. 
Since this only happens on this Root Port, I can send v3 as the quirk. 
Thanks for bearing with me :)

Best Regards,
Ryan Brue

