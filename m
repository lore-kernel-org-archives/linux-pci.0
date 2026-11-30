Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032272;
	b=Y6zRWe9Eip/e4spTDcLg7ESqiRUtiJc3epe5MJ6Adxr8gmZqkj7R4gKFvOd30XAlwfpY
	 Z/3kdE5fiVnPg3qRvHGxn4isCyqISH2YRLm4ekgEFSBo7vAeu9RigwCesX7uBD1hi0S+3
	 uqplBQO9vKdh+kcTWDMlkxP7ijoTyUcRCZ+NdiIg/4cwk0BPZ2enWOuup/1nTQRpEGsp2
	 LJ8TJZ+3fLrVMU/tJ0vWYkh58U2CO87EVfcCshf5g5MEpmNn9GHBOa1UjLkJl6pdFHH3V
	 KQ0i4pdpzFSiuIOzqQdwdqTQlDe90itHEnKd3fnfyu5V2iCjDwVC8GLNn23XfuK5KaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032272;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=xfpBuHy+XDryXCezsSfSijCclJwPlKnH/hJeZkzgtMc=;
	b=unC20lwYrLancuZNZ8AW9CviBKuXXrfDi347Lp6NCo/6Ba1Izb08SPdnfsKR/2I2Zzj2
	 Rixra3L4tU5WVtVy8nIxNlemF7REUfMjBwWRrk5huGy+dKddD13ef2LJJl1S5oJsxI3dL
	 e6vdSHYPefTlkjvN4bIArwxVoxGnLZV0CpZswmH0IRuwXiIPvFGhfqnFAOu4IJYDefT+y
	 B4dBM1I1BmiToC322OFna+HcORwII2ynIz5vafphYJtiVb8fPVaxxy4wzvYmjfrbbqVtc
	 5pB90VHx86E6eDSW/qAEfBE7CeLIAQF1zOQMlu4nKW3n17H72a+Pg3Ru3m2QMP2KGSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=KdPtrmZz;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46EF760A383C
	for <linux-pci@vger.kernel.org>; Mon, 30 Nov 2026 09:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46EF760A383C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=KdPtrmZz
Received: from [141.14.220.44] (g44.guest.molgen.mpg.de [141.14.220.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id E48474C442F806;
	Mon, 30 Nov 2026 10:49:25 +0100 (CET)
Message-ID: <2210ce22-0a8a-46b7-993e-0b00d9b95d7f@molgen.mpg.de>
Date: Mon, 30 Nov 2026 10:49:24 +0100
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
Subject: Re: [PATCH v2] PCI/MSI: Retry a mismatched MSI-X message once during
 restore
To: Xu Rao <raoxu@uniontech.com>
Cc: bhelgaas@google.com, luiz.von.dentz@intel.com, tglx@kernel.org,
 wangruikang@iscas.ac.cn, pengpeng@iscas.ac.cn, ligongwei@kylinos.cn,
 maciej.fijalkowski@intel.com, halves@igalia.com, 18255117159@163.com,
 xiangzao@linux.alibaba.com, vidyas@nvidia.com, lihaoxiang@isrc.iscas.ac.cn,
 linux-pci@vger.kernel.org
References: <86A15F7DC608A2E9+20261130075042.726555-1-raoxu@uniontech.com>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <86A15F7DC608A2E9+20261130075042.726555-1-raoxu@uniontech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1796032166; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=xfpBuHy+XDryXCezsSfSijCclJwPlKnH/hJeZkzgtMc=; 
	b=KdPtrmZzb+YTpE/eehetM4KNo0qCTwDIAw0iw2Za/FQIoZxb/lUdWuzK25GFCMnj80qDOuYS5zKs
	ispjslFTbcoc1NsUTJ6eIi3VAzKDy9kKm8MRMZ0KkSv6zlXhnbSgeJpF82sXdX0DB7mqhGiQapryni
	8Vd6Fx3KrIIn+Zq3S5n7B5OUE52HPatMhICx96F56ljb981PEAYjIssIG5UyALNGlN2QtZ92R2yU9S
	bADC7SgDpIhs2FbT6WJPk8cS2np3IUzWybg0dD6uBWcb60WvFmaeM4TtrnNZ7RKwtwwFEeqAsIdAXu
	6JSCSF4df/xU6O5dS0uyCHLdZhfyc+nA==

Dear Xu,


Thank you for your patch.

Am 30.11.26 um 08:50 schrieb raoxu:
> From: Xu Rao <raoxu@uniontech.com>
> 
> Repeated S3 cycles on an Inspur CE720F2 with a Phytium D3000 CPU
> leave its Renesas xHCI controller (0000:04:00.0, 1912:0014) without
> working interrupts. The keyboard and mouse stop responding, and
> newly attached USB devices cannot be used. Manually resetting the
> controller restores operation.
> 
> The failure was reproduced on UOS 6.6.0-arm64-desktop, revision
> d7bafad345e0, build #5.

UOS is not well known, and the commit hash is not a Linux one. Should 
you resend maybe add an URL?

> The affected kernel already includes commit 231c7a57d193

Name the Linux kernel version?

> ("PCI/MSI: Enable memory decoding before restoring MSI-X messages").
> However, inconsistent MSI-X message readbacks still occur after the
> messages have been restored.
> 
> Read back each non-virtual MSI-X message after restoring it when the
> device is in D0 and its PCI channel is online. If the message differs
> from the cached value, retry the write once before restoring vector
> control. Skip the readback when the PCI channel is offline, consistent
> with the existing MSI-X programming paths.
> 
> In an earlier diagnostic run of 500 S3 cycles, nine initial MSI-X
> message readbacks differed from the cached values. All nine matched
> after one additional write. Subsequent testing of the single-retry
> approach completed 1000 S3 cycles without reproducing the failure.
> 
> Signed-off-by: Xu Rao <raoxu@uniontech.com>
> ---
> Changes in v2:
> - Use pci_channel_offline() instead of pci_dev_is_disconnected() to
>    avoid MSI-X table reads while the PCI channel is frozen or permanently
>    failed, as pointed out by Sashiko AI review.
> - Keep the single-retry mechanism unchanged and update the test results
>    to 1000 successful S3 cycles on the affected platform.
> 
> v1: https://lore.kernel.org/all/4EDB2ADA2CFC5963+20261126064901.1798104-1-raoxu@uniontech.com/
> Review: https://lore.kernel.org/all/sashiko-outbox-234935@kernel.org/
> 
>   drivers/pci/msi/msi.c | 10 ++++++++++
>   1 file changed, 10 insertions(+)
> 
> diff --git a/drivers/pci/msi/msi.c b/drivers/pci/msi/msi.c
> index 8a0133a6a28632261c2f5efd399efddddd011eab..f7d6dec60ce7ab038a5b6abe6eb751b34b5beaad 100644
> --- a/drivers/pci/msi/msi.c
> +++ b/drivers/pci/msi/msi.c
> @@ -871,6 +871,7 @@ int __pci_enable_msix_range(struct pci_dev *dev, struct msix_entry *entries, int
>   void __pci_restore_msix_state(struct pci_dev *dev)
>   {
>   	struct msi_desc *entry;
> +	struct msi_msg actual;

actual_msi? actual_msg?

>   	bool write_msg;
>   	u16 cmd;
>   
> @@ -896,6 +897,15 @@ void __pci_restore_msix_state(struct pci_dev *dev)
>   		msi_for_each_desc(entry, &dev->dev, MSI_DESC_ALL) {
>   			if (write_msg)
>   				__pci_write_msi_msg(entry, &entry->msg);
> +			if (write_msg && dev->current_state == PCI_D0 &&

Remove `write_msg &&`, and move the code under the first if condition?

> +			    !pci_channel_offline(dev) &&
> +			    !entry->pci.msi_attrib.is_virtual) {
> +				__pci_read_msi_msg(entry, &actual);
> +				if (actual.address_lo != entry->msg.address_lo ||
> +				    actual.address_hi != entry->msg.address_hi ||
> +				    actual.data != entry->msg.data)
> +					__pci_write_msi_msg(entry, &entry->msg);

Log a message?

> +			}
>   			pci_msix_write_vector_ctrl(entry, entry->pci.msix_ctrl);
>   		}
>   	}

Kind regards,

Paul
