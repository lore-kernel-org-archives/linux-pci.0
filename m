Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519721;
	b=OoCUQqu1FjKjBdJkVrEc7dZtMBeiVrkXPI5TQXtpRb+1QYdzjZ2Vb+kpGvskyfQY8OIK
	 RFmQOENU3t76vwE96iV+9OYby+9mU3YS5/fKyKR9vxYEGVEIK/R35b5PpJXBlfA7f04VR
	 P3bihtTmBiYfSbpk+SG0CT1/Arc5V7X+iKsHFrJVVkiVT9fOLJMMrejqRyVmj2XC/ECjG
	 /34awkeIAJY5hxZ/vJvANvTInOnInoFP3lMajK3MWvKksyx1UHVQmOyscKs3j9c7inhHe
	 w9yf7WzL+3+40I+CG2TXS/qGV6APElggfB6GcKfm7DNE5XF/8jlJw3bOvTDawvZWuLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZEKbvDL297CdR480/mRWw4VW5wWfVeK3XKj5jIfbPJI=;
	b=vgjJwvtw3PMPbI90GveMW24IX8Z5S1iseyGYbrmuHLP70nQIc1++aklFRoqtE8+v/6LE
	 3VrVsnQTzSe/liPMD9rOjMtTKwMFXvlk2ZP0W8xm1TUbNvnO95RvL9kYdy1rjgLziLVU8
	 r6L6PB/pphkIpCI1/usKa7ADR20jyxGwfggZbPVPmgx7q51s+/3ZZdkSqjcxINhuUS3EG
	 /gNYsdIdxZSNq2kg9GABXVI0STeweJTLkVAOOiMV6ttMPO3YBPkRMs6EBnyVCFtuTGOci
	 W2s8ODL/1RcG9mti/UoKwuhlXAYLNBnbycwUzheF7fcAM4wf65iYTu43h94Uq+n8ZxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHSK5gOU;
	arc=none smtp.remote-ip=74.125.231.132
Received: from mail-oo2-f4.google.com (mail-oo2-f4.google.com [74.125.231.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30A1606A323
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 15:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E30A1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHSK5gOU
Received: by mail-oo2-f4.google.com with SMTP id 006d021491bc7-70399d7f076so334113eaf.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 07:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519719; x=1798124519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEKbvDL297CdR480/mRWw4VW5wWfVeK3XKj5jIfbPJI=;
        b=QHSK5gOUnfZOc90KS03agwtl7w79W7G1WKfuSlw4I/wujBAJrNBmZFC8iRVgrRHvLP
         t77ESiFHIKmdb6dCDSSaZv9ARqc7+GzfsWBeYT98pw4IIE9VrbdKZnlukz6/rkpqF24S
         DAVawH/QbTwMDaofx1BzfyHyRWQ+336ersWjP7hn5d7kF/iYsW6njh7NcMViIeu+Hfj7
         WQYkB7m29aPhHDih6UIAvLn3SdN7EtQUGKNwAQT6RkILu+KlzUMEqx5kT0x+u1qmr6D3
         ckqeWHkg/pHzzD8pyY2trq6Nc/bdZIGIqWbG9pSGijK82c6KOeGs7T2KVB4aEPr3Ziio
         FNDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519719; x=1798124519;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEKbvDL297CdR480/mRWw4VW5wWfVeK3XKj5jIfbPJI=;
        b=NVIj1B2KuqOsBeUhreYMGZkXhTycD8lQEFMDey+6Eo7Ghfrputc99vf1tXfyqOk9T1
         F1r9MCDJP60LdLz826KRgLRPBVLYInXAhQ58hh6gUIAazCq+Jdmk+Wy0eh9VYiOIm+18
         68k1O4003bmbEts3+HMucs5iAvf7u7SZFzjU3yHr/LE3sMgPKzfZvbig9TeejAtJwGfg
         ztCVysNRH6q74jX6bsUn1Dx4l/gyO3jB0BT5ZlTfV0bJpTWRIz3Qusvure9NIZZ888QX
         Ylh5oIDoK5Ar+FfJEj5pWkxQeSET7pSc6mbgbNa3E8lJvvPVcoMUUeHXtCRdLcGvSs8n
         ku+Q==
X-Gm-Message-State: AB4q+uEL4DngJOuI47oi9XYBgXksiDhQ+BvzsHlcS5eJi+DOAKJcWqcq
	QTnMGUPVhWkqniQ2miJs6nHxZe/iu8aJkytsr+eRMBUr7pDpRcU7J6tO
X-Gm-Gg: AZFdTZcc8mvvHbldO3SneG31tV2/R0AiGV6KL8dJwSwAV+eAohxt+B8/61qFqpBWNbC
	dSLrJlIC9piqHOII65L6v3ZvDfJcJRseL+H9KuDWxAu2AJUQqSJv4OtPrEDha5EqB2KqaZ8BikR
	meoDT5ehPC3eR+DuV5/51fUVGVUDHbjufy0A/5dLj6M91TWQzpZDyfyqf+jVVU+gpKhzAyZ2sNs
	TMoa0B2FpWxfSRzY0r54lDOg9oBJJESE8ovdcSzCeNKJOUHo92oW0mqMZyXwBBXlLs0GNyNlrYc
	Qc9Esl5ncUuMsN7UXJw567+6geW/HeGsg8INTwXxei2nhHWgQ7dY2qDv00UzK82qUQD/UcmdH8t
	QsBPLTrlClX2x2FQlBjq+ujGdgwWEzMvtqSur91Xm92/PZNS77lr0Okew0yipcB3vOiDdTRi99K
	/WTGS8jkcpKWdK2lGHn7FsAQgSoDtK137xUSw5ReLTKXuRDH+mGzfG+vn5nhIflan7aA/0/ISUH
	fGwtoIZaMy78nxvLfrwvKK1oW32DWd8fn1yS6pk1yvh5ipwVD2/RMbTOTqHEBfVUR+lf9PQEWNN
	/7b7SP5xwk53iD3S8OaMSkd94CFTsgE2+whyh+twkHrdQsjdt9Xmko0+OHPBwVfsg4w=
X-Received: by 2002:a05:6820:151c:b0:728:b3fe:18e8 with SMTP id 006d021491bc7-728b3fe1af6mr219238eaf.69.1797519718682;
        Thu, 17 Dec 2026 07:01:58 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71e01122e7bsm7223450eaf.7.2026.12.17.07.01.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 07:01:56 -0800 (PST)
Message-ID: <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
Date: Thu, 17 Dec 2026 09:01:55 -0600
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
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <sashiko-outbox-274606@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Both are valid, thanks. v2 will hold a runtime PM reference until the 
work item has run, flush it in pcie_pme_suspend(), and only clear 
port->pme_poll if the port’s own PME Status was set.


Best Regards,
Ryan Brue

