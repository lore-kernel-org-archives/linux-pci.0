Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514803;
	b=m/9Ir1CinSHeAGmQ4H5WHBHYksE4CBKGVwrZtAQ59Khnum977skJTOaUJF77g+GlDiAL
	 q9CFQ4E6hlzJgdCfht46PLzAA5aYNaoPOA0W0i+2NoFEmepuFZbjq25/XFfeotOcrJSyq
	 m7Y5AjtjutWhaBaozxIR98UsTyz7vCJ0cHEoCbMk2BhY/cxl34HtSm4S/ffgoVQYRaEAj
	 8iXDW+m4rZT0vwSaSuwr4fEe5LeV0rB7moXVCWVRUCW+iJsUaWgB/RbRBSd09o/YQUR9D
	 6TaCwG+YE1AjKBEn99R8739npMdfw9iNWtLikI89NLCWoBtPwwU2ISeORrccISoDDdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514803;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=y2H1wuqXffTgwauBJCzgmlXcMnwrMgv4LyXzc1v4jro=;
	b=spwZ+BueZVwWBEDX4Bg0oai7JxXkKFd+v8AGBmfwn0w7/55Lc7eyaP1Uo7LXUxEecYQE
	 BVGNft0A2tf61P1HmmF0/S33MISpR/5qyDM9NB4RtJGV3kqsxx5QhKpfy/6/5ZVvtaqjy
	 yoU++uwaURTZzRsTv3WuLEi64ZhJa7sncWBakzvU8J2324J0Ni5eHqswud+hdZMOLN/IQ
	 bT5sfYUMdWmABpqbymRTeoN3bQ/CpfvN/DxICZMj+KFV593fGl2oW0j55CXtoi7enkDhv
	 mzeimUbMxADTYbtClBK2q+BEnJXzwmWTIIaWO1sasJ/teYBE3GwpkDKAiSSH4Mkkbfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957F7606A31D;
	Thu, 17 Dec 2026 13:40:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F89F1F00936;
	Thu, 17 Dec 2026 13:40:01 +0000 (UTC)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 10/12] PCI: apple: Remove MSI parent IRQ domain on
 probe failure or removal
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lee Jones <lee@kernel.org>, linux-pci@vger.kernel.org
In-Reply-To: <sashiko-outbox-264086@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
 <20261211162734.32596-11-lee@kernel.org>
 <sashiko-outbox-264086@kernel.org>
Date: Thu, 17 Dec 2026 19:09:58 +0530
Message-Id: <179751479855.62896.5026221456733061566.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=555;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=lWHJLeczuOyPPFZtivBC5htNwPhEkpGC4oLbl7iAcxg=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrI+YxPiWI5rM71fQRLfZcPJKxDM5XFj4HkPSxG
 UbzkME3q9iJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayPmMQAKCRBVnxHm/pHO
 9YzNB/40HAVyLCNVi/uZbnVDqqOJrwlYcTtGnH6vMsEb9oiNdYPqiXL1LN6GpIoe90W5XWqUtYG
 FEq1FWeWo6iH/ZJjNW2PRC6HC/knK0aVI4QwLo8fi3fsOQBHNvHMMrCRTu9IQ6cPNZFwS9qkwDx
 isvCLCpZRNrmIe0sZKmDvkGd/uXhNH3EroH0WlyLANLCWpm8Ejuamjt0vtbCvPjkjq1AMcMTpY0
 22IsW6ujN85+8slvfCDKKpuiOXGLaN6962b+Vy+6BM0YYX+ye6I5/9nTGO+crKHO0jTVjQE1uam
 m1ho4O8H2nQ/E+57Iu+ZiTS/rMokrA4Gw1ZZAcyVlMu5YNYV
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-11 17:15 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] PCI: apple: module unload removes active MSI domain without
>   remove callback
> - [Medium] PCI: apple: irq_domain_remove() runs on rmmod before PCI bus
>   teardown

This driver is not unloadable anymore:
https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/commit/?h=controller/apple&id=352567057850fed58b5a430fa119ee20641cf5a2

So these concerns are not valid.

- Mani


