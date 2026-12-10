Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893059;
	b=Z39eJQApNRxQBSMMQhweitQWvUYNJP56DJRQhbg90NnwvP57c7I2PXuEy17qhW2QnqhV
	 D43omQh0hhPDjXotf9Spzc3u3U+xlZ0c0CFMZKq1UyE/sjt7/koEGqBTSPWiNA0RocgcV
	 vsCjJQpkA+fZl5va9dP/fJsj/BSCN0VPo+icmLM4bbkmh5hbOGeSrPCihFnH2Eh4pJuzN
	 s/LzUZrQlxgQbSCQ5xDftlI0LEFdL+Jhz/DWClcu2oGsUtKy4ulGWNRFEhjR3s9QKv1re
	 aLJ/iHYfHu4dh6ViCUoIFwNgczW1D5y+X5vWmfVrDC/h2fUBC+po20U+mxhWs8JK9UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893059;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=qnnWpetaPBG748Z3evmH8IW4Qn12TRXhOLjJYiooYMWdmZyzKUlH+cRTgif/gdbQbpwP
	 LLkkpkW2cZsVxAq1R6POHHz6hnNpSXgXs0nvwknwta/ZNCaHXvgqnNtNAL27FJe8pbex6
	 5uEmYic/KiuYghC+sLKptms0/Whkby9Ps6yWP1HtXnNhzCykeLNR/GC/oERInmD7bpzJy
	 RMWeubDG4yCWtYOKCLZ+UCakX+5jMg92DzfzL4jGPNd5M/7Tn0s6rdrbEIgDek3mRrUmC
	 QDz/2Q+aln8zGOth0C6FFAMi02E0LYyd2yfoqVHhE8CBKBHHOsf4FLNt3NKzPfBi6Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=VYROLSpl;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=kenlId6D;
	arc=none smtp.remote-ip=23.251.234.2
Received: from e234-2.smtp-out.ap-northeast-1.amazonses.com (e234-2.smtp-out.ap-northeast-1.amazonses.com [23.251.234.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC515606A31D
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 08:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC515606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=VYROLSpl;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=kenlId6D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893057;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=VYROLSplaH1mW0v0Nt6CcD9zZlcN/LlwkQ3pNvdkDilNtwcWieOLEGbtXMvUl/p5
	byMSAc6dPAJSiCXlD8jlBX6CbelNtWkLinFoS+99DbFUnrRxBy2fV3D9bYuBxEF4+I3
	EUR39h/e9XyizDaya6M8F0s7yc6uDv5cgPn/05qoJTTDbTVcP/eSJL9KwIVm6BIKuHo
	ftTpzJo/DWvMdf2HqtLGL1vqO+pQCC1kk4gco/GljsNih8sVDZXQiZ4Rcx+oKnjJnev
	4bDGJ06kGUEk3zepbogNQMY4t5sxo8Yd2LT5ykDGI/Pu8zbS2U04Ynba1rSy4/QW7Ew
	XQ+2o9VNDw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893057;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=kenlId6DmMVjArviQcUupGpLlNQIoUeAJg9kSVwmd97eAJuBK0pLzX6x55Sn1+Bm
	Xtc4qTegjEiyJYVr0GkvnrIUBZFd0ouza9HQo6wYTi5ZLYY+z5TJNljJbbcq5XcRoiH
	weYurIim7wuJP2WNQFRfPtJ5r5NSr/QuxgwDVwFU=
From: Customer Care <care@chinamailservice.com>
To: linux-pci@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8D?=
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
Message-ID: <010601a25f2c2286-e41f0af3-975a-40c6-bc54-a7de78c0acd5-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:57:37 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.2

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8D=E2=80=8C
