Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329777;
	b=rsjeUr6iSGMymz6eK2jopdKQjD33x/wNPMLTkuK753WzR0NmvEzHeNf6I3TgQQBE169l
	 pP6IHEA7tsC+8JPs4ZqVOz5dJHDnFhCOiEcHsbJNSbxyg350yue8QeOA/2mAOPQDu7fYn
	 WXwy4uWV8II5YjxN7UK20dSALhUl5bRpVo0FCCF/h67FUQggZyZ2bSq3zMXphQQ9XP6ly
	 Ya3aqOia1HncKcuqg2ia2IqUou/IP4ytrBQYgEcrHt41yn+d7F6WLTySt3nWZ83L6Dl5d
	 iG5yTqD0zZxB/NCzAkTEs6gPMsIuPv767q6K/D+JCrl92lXmSH7T7HzKnlcv5JJHuYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329777;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xfjlb6JJKknEiPzWscZdSdnPgoP96Us2As/ZxURHCRk=;
	b=ZcoVWZPejt3Eb7M1J9R4sr1zsR2jNVmjJ7ouDECXwbc0f8qb8G3daAeYjwqCsq0Tz1z2
	 94BB02tIBK15R4efn936879a7OpMXe9OwnEp5Flq49a6qLYi2Gm9GyNhnEIMm6cOGYoL3
	 MDiaWpPyTnknR0gk5X90ceo/MvSKQw170lnP+jpbRWTuppSkyjTm1VkMWd83RXLNbs/5Y
	 guT8d5AVsXxRC5by+51rVxQ6sF96T8oCJqFq2z7JE67x3MbK6C7nH7cniKTwTXMCnfKRO
	 XrMk5cXzN316hN7luK1yqHcPhllndGLKcYKkKEd0gKBYzl9Qs2xhIX6CejTs36ZiILQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=b1K1Bsqk;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF6A606A31D;
	Tue, 15 Dec 2026 10:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=b1K1Bsqk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797329772;
	bh=Xfjlb6JJKknEiPzWscZdSdnPgoP96Us2As/ZxURHCRk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b1K1Bsqk3x1qrWNH8GxV+SR6KS5m2qFOU5qCYkzuDDEbCP5Vkhtqr4gNaOSe/LV0i
	 w2Wy7LCRni1dMBQDOYhm7UZ7e++eYQhrrgDNAQ/xgrjquCrsQ2XFeJlYsC/ZD4UN+P
	 ul5Z+FcRyw+uXLcMiMdHA+QC1DKAWgyVRngKQaAs=
Received: from localhost.localdomain ([107.173.101.132])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 40699A49; Tue, 15 Dec 2026 18:16:06 +0800
X-QQ-mid: xmsmtpt1797329766troiszlm7
Message-ID: <tencent_DB41EE30E15ECF30D466201682CD5BA3B507@qq.com>
X-QQ-XMAILINFO: NU8eBzUWfc8FzANAbuJSn/28WhhC8CWOOTpzB2lcKVWYefKInLZ6JCW4j9UxEp
	 DABnpGoQbZ4djnsuRdqLe/dAnQU3OK08XszOLufQ8/Cq3JBFQ/pvB/OntM05ROwOgza+TXY1LFSp
	 uD2x8L+QlCskHMbV411mJ6Jn0/xNs6ILcdvJKfRUXC8IDjq7AV39kiFElm2NsnH96XHcQSlYgHLP
	 Qhd2UpqghzCeES7mgVDC2jmo5MX6eDfOXhJiC6yxZPINF09q6v8vmOSKHOGn3topfZ13b8w0eT2Q
	 uXVCZIkLW+kDs3itqG7dNwictVGG1djI09kJkIhW2rCmAsNi/iIVF3yzDLko+Yn4Nd/tvNOiQc6v
	 y2P05FDjtyN5qMqVpl8rbuATnfvFSFozBIzWShDGSkkuFgDxVFcOMs01YuH5713oEj6fGy0qLW31
	 Z34G36r/GB8FQx7t200yeibHcBKk/7XqQTtkJwmb35sWZ9LZybC2BqXi6OlVbMwfmkJl7u91OqkJ
	 n/gJFciImDHGzrNqdh6jtxsNoI1+n2D2Nlu2C+/seqIR7l9Hee3gOPrMhH3ZLFjhEKPO429HwqsU
	 Iyd0qzjO5yDENNo3a4uIWeVORwkD0FGuksBF64wsdq+0PykXvC1/kME6W6BAZzKFEuCEXM6UfRTP
	 78BMrI9Zcon+MCRTiKn21ynp9d3awBoZcIZp17UIrv5vJVggQylhJRZiN07VwNivsms/xSiOGnKn
	 7CfHtbe1tYmjc9laXMSIMe8Mp18560DhyDUhLb7Bg22z29NLtQqjeoajTnTF3zES2sup2PqlFFNK
	 P1fpBL4U98D3EOb8SgDd0+LNz1fBbQOIVf+RNs5rKXBZhswgD4mOJ7Vte8BUZIPjTNkGmUkadep3
	 0ICti4IZZKL7uiEQT6d43nhgyBtky0pzA1wF/FCWIaqs2n7WL3/rfKgzC67aVrya8dlcp1Qp1Hvs
	 x5KSltJFtyj5nq9DNNjcRNEBvqeJ8c2u91vPZryBDxZ57MUWjSYnyPN+BMp5NojpZfZX8D3aTZT+
	 sNBJ74wZEHC2c/wHn8JWVg4rP6tdI=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: "Ziyou Wang (Lenovo)" <ziyou.dev@foxmail.com>
To: lukas@wunner.de
Cc: bhelgaas@google.com,
	brett.creeley@amd.com,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	sathyanarayanan.kuppuswamy@linux.intel.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] PCI/DPC: Increase recovery timeout to 60 seconds
Date: Tue, 15 Dec 2026 18:16:05 +0800
X-OQ-MSGID: <20261215101605.2546314-1-ziyou.dev@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_646202B910D8DCC6ADF5705708D37A8EA20A@qq.com>
References: <tencent_646202B910D8DCC6ADF5705708D37A8EA20A@qq.com>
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

Hi Lukas,

Gentle ping on v3.

Thanks,
Ziyou

