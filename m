Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562202;
	b=4Q+qDeBXkDTHB9jF4WEJGMiQmiIqlafcO/aLA4Ba7j8IdmO1NA+/7xe2iSg29V/tXQmR
	 N2UemrdiGkLbmUX7DaU7mXlIFfO+7tceSscqRbzjNmDiXbe8AEUZBAUPg0FDrD99+eW5v
	 StMjDx19vr7vzaPKzWDDOgekUOYt4JNBcTUFBx3p8ec+5yGE08TqKL3A9j9NAuepIRkcU
	 6pxErSKLh2PkQr50JlEOZ3dRwxitHpYTJ9FpOvaEH7o/kUiksF3+6LlqQjP326/HxRnKU
	 sHINwezpTv0d7gSCMOikbRBQv/eF6rhTMH2Pz/RJj//pD+BurgWIRM9LBXVeJ0RxygA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562202;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=D2gQ94SOB2GPThcnwvi/NUzdpMl6k5MsuL8mRE1Tses=;
	b=lDB5G7Uy22l0RwvGva/bbHAjzVAQiJ0Rah4as1qohs45vzbFvwivtXkCUNrbZ1BdgTyc
	 gOLktR9zFNRHuTFxsofODxVmwagdGyscFMPeDS+dwbioqKzuphgaTrrW6lBvCBSbozUQd
	 OSIN+CtMpSHw8GHsci3rEmpByELUCBRSzydhGWP5AHwyrO2JjPT6aCQJfa8P2dRyYrfbO
	 OSNI5IdxEPQZoeuu22b1w0rdmpUpDiBknfXCWZxiKoo0dxZhQMtSIVLmk3ZBWT5VWzO2w
	 CrChF7nGQ+x5WCBInDcF2DdBuXUxTtx046sjm67rNbuHeEhl6wAT+NVQDsg7vOgYwJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VFp49HN5;
	arc=none smtp.remote-ip=210.79.60.209
Received: from mail-m60209.netease.com (mail-m60209.netease.com [210.79.60.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0354606A31D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 02:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0354606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VFp49HN5
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 715f87e11;
	Fri, 18 Dec 2026 10:49:50 +0800 (GMT+08:00)
Message-ID: <990d8e0a-3892-4dc3-9c3c-e316b3b1bb42@rock-chips.com>
Date: Fri, 18 Dec 2026 10:49:46 +0800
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
Cc: shawn.lin@rock-chips.com, westeri@kernel.org, mani@kernel.org,
 linux-pci@vger.kernel.org, Yunlong Li <lyl_131215@163.com>,
 bhelgaas@google.com
Subject: Re: [PATCH] PCI/PTM: Fix context update write buffer size
To: Hans Zhang <18255117159@163.com>
References: <20261218015102.3331856-1-18255117159@163.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261218015102.3331856-1-18255117159@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2870e49ed03a4kunmaed0d09a53521
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaH0JDVkIdHU0eHkkYSEkeT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=VFp49HN5KLmMwgvo1w8mjpfekyt5IWHMYwbX0zUOkdR+FQBUBsEqKSC21wU48o3GsDsHS7gXn1SdrAoytN5dbmlfkHqsYN1nmZG0l2spoLbJouVFCmXEmq98bEU/WU5+QvNtiYjHAdDydjfHBkvO88CXoRp7DAOg7K3eUFuTHuw=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=D2gQ94SOB2GPThcnwvi/NUzdpMl6k5MsuL8mRE1Tses=;
	h=date:mime-version:subject:message-id:from;

在 2026/12/18 星期五 9:51, Hans Zhang 写道:
> context_update_write() uses a 7-byte buffer to read the PTM context
> update mode.  Writing "manual\n" via "echo manual > context_update" is
> 7 bytes including the newline, so count >= sizeof(buf) (7 >= 7) rejects
> it.  The "auto" mode ("auto\n", 5 bytes) is accepted, and the read path
> prints "manual\n", so manual mode is inconsistent.
> 
> Increase the buffer to 8 bytes so the 7-byte "manual\n" input fits with
> room for the terminating NUL written by buf[count] = '\0'.
> 

Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>

> Fixes: 132833405e61 ("PCI: Add debugfs support for exposing PTM context")
> Co-developed-by: Yunlong Li <lyl_131215@163.com>
> Signed-off-by: Yunlong Li <lyl_131215@163.com>
> Signed-off-by: Hans Zhang <18255117159@163.com>
> ---
>   drivers/pci/pcie/ptm.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/pcie/ptm.c b/drivers/pci/pcie/ptm.c
> index bd3bd39f6372..18dd36c43f22 100644
> --- a/drivers/pci/pcie/ptm.c
> +++ b/drivers/pci/pcie/ptm.c
> @@ -286,7 +286,7 @@ static ssize_t context_update_write(struct file *file, const char __user *ubuf,
>   			     size_t count, loff_t *ppos)
>   {
>   	struct pci_ptm_debugfs *ptm_debugfs = file->private_data;
> -	char buf[7];
> +	char buf[8];
>   	int ret;
>   	u8 mode;
>   

