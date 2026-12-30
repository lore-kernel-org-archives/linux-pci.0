Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798689289;
	b=ILIq/yUIK8Du7AXU0G6A1WPK8XQFYj4F93Le7nflztFXooxNbOMEsEoO6/5XaPgEhM6e
	 6uON+8Yb7xlfOzZAFGHt6lCaHi6fMYtqLj8mSjhyd5L9o5P21hGZ8SqoY5OSqki2JySeQ
	 AKSLRoAqILQ8au29OddYGtcANul3nzSw7lT6KVkVTExiR5vAgpTFby11w+K0cxyJyye5F
	 aHTIFrvhS9ZzhJgYBcLdjKffDi7hse219Sml1EVNNdkvJIL99NkQJ4Gyyi2E8kiA4u26p
	 6zhhKgVPJe52K/NXkj2lUnPLbmfGOQGceGIUaDAWvUigpt79tdBCU5CtLWl6DCCZC0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689289;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=LY3HUooRrS7xzXeFZNeHi7I7uhyaxHwb3bhb5J4xypU=;
	b=CNt4IDJC5b7B4ezkjfZ+frnlSuKxNB/H5QxcyiSjrjvHMq3iAfAlHJRsU+AWDnScThED
	 9sQ0fAvrcwsNvk03IP9XVn5iL3Vl+FtqP5EbDsR4Bagkvtlu8wi50pXtOlJpO++nmUJ5d
	 3YBKtGDFGqr3WbWlvR0y3wy2/oqp6V5TSa4gXwNJFJBKUKA/btTSzci6RG6ksiEfF/HXr
	 Bn0h7Cx3OYIvk7d5reuLwEqErnkJOWFGbtyAaH8g3z73EYdTH7QY8+oFAaV8Mk1IOjcer
	 brJI6uaaOS0+XphiAbbgBVuQuOABSl63VauenhbZCJQjHlMhapdQqZmCGewIwal4XyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=cXlB3HDk;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80173606A31F;
	Thu, 31 Dec 2026 03:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80173606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=cXlB3HDk
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4k0CkX6ZHpz8vfS;
	Thu, 31 Dec 2026 04:54:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798689284;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LY3HUooRrS7xzXeFZNeHi7I7uhyaxHwb3bhb5J4xypU=;
	b=cXlB3HDkg6N6PoLuotpEFWoUvm2i9utYZJAljsu17JbSj510gm0SaCUogSr7Qiy0Zo+y4l
	bUaaWSt+vwJGirUVMsg89IuC1jjVUohcMhb48vq66JEFx8J3IbsIOlvo+IFEBYcdKNZRxY
	Kpno3WXyluH5wBkNVe+DGo2Fxw/RBLG3B84X2EnJdQg3phX0wOnYALsAygWA1TwlacTI8r
	dDpFbDbPMi5NHuK1A7jr7yFHspL3ms2tosF5/3PJrdltQLfuiM6SovXZbautyjWnNsIhjM
	+T5LG9tfKbRCYGLLLi2m78XBIRUT9A2kAFudj6DEMNiUIsGk9evSoPqcTeR52w==
Message-ID: <ac232186-bac7-48ff-82c3-d4fb7fa62eac@mailbox.org>
Date: Wed, 30 Dec 2026 18:09:13 +0100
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
Subject: Re: [PATCH v2] PCI: keystone: Deinitialize endpoint on remove
To: Guangshuo Li <lgs201920130244@gmail.com>, lpieralisi@kernel.org,
 kwilczynski@kernel.org, mani@kernel.org, robh@kernel.org, bhelgaas@google.com
Cc: s-vadapalli@ti.com, Frank.Li@nxp.com, cassel@kernel.org,
 dbgh9129@gmail.com, kishon@kernel.org, den@valinux.co.jp, nm@ti.com,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, dinghao.liu@sdu.edu.cn, guoshanqing@sdu.edu.cn
References: <20261230131630.1745139-1-lgs201920130244@gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261230131630.1745139-1-lgs201920130244@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 5bd0a4d5adde9f152ee
X-MBO-RS-META: jbpn9i7xxhrknqfupw9ej45oefuao85a

On 12/30/26 2:16 PM, Guangshuo Li wrote:

[...]

> @@ -1336,8 +1338,14 @@ static int ks_pcie_probe(struct platform_device *pdev)
>   static void ks_pcie_remove(struct platform_device *pdev)
>   {
>   	struct keystone_pcie *ks_pcie = platform_get_drvdata(pdev);
> +	struct dw_pcie *pci = ks_pcie->pci;
>   	struct device *dev = &pdev->dev;
>   
> +	if (ks_pcie->mode == DW_PCIE_EP_TYPE) {
> +		pci_epc_deinit_notify(pci->ep.epc);
> +		dw_pcie_ep_deinit(&pci->ep);

Do you also need to call dw_pcie_ep_cleanup() ?
