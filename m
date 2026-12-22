Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903234;
	b=Jlt1w6YgpQRYZ4LJFmXfRX8o1rdyMKy8SWwfH4ULkBs6ecaJIZ3ATZo1PkGU9uZp3Lss
	 rxk1u2HOEkVnSF8UtljykhHUdybI/y/pYG/OA/41C2V+Xlt68ztkeuYQRDnITJqGXsmAY
	 mGQYOGEZK8JnWpT9guQ4fNodOhXTN7xZn0TOTjwMAh1rq67G2rUP8Wct7m1o+/th2B3QJ
	 upCHA2l3YZ6h5YpG36GY1w701kapvbniovKm41muN6H5PjyRum/cmwEblRTkGtjVVSJbh
	 cNSumKsodvZWrVYCJNJVA+efYlfyyjOEMczuprdOi46PW9evv1ee6kXpS0yxNfUejFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903234;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=po6Qmae3sDxKfWY5DplwakMW9HPdCJKB/Z4xqawNbiw=;
	b=kpn9fIhR5nLdwAdDm6OWyLHjBMVsgVZ9KdPjIPD9rcGuKvshLtp/BpZcxKPxH5Tqu8zj
	 nxGCqNPfkq17kOSzi4QWIWGpm6Jj05www0W8prnHq5J66p95JobVQz2zdK3hoeFm5VeR8
	 eDZ6Y7bgMb/WGEAdtWWAZVZjSz+Lj15HUzF17ZTPGFy32rBrycUHYXH2ZyxFBcsEf30qy
	 eKrU0/z3H8vEw4E3f3nV61+8JIhgUicnNQ5upKgSwqES8jCOl52tSa3pYz1OYHPthz6i3
	 bENVNoa/QEGHwCvryGiPDOnfp/GdWqnJOFphQHugKkGy19abvZpKM0dQNqMiVR/QqTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2rS0I+o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A918606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 01:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2rS0I+o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2EF11F000DA;
	Tue, 22 Dec 2026 01:33:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797903234;
	bh=po6Qmae3sDxKfWY5DplwakMW9HPdCJKB/Z4xqawNbiw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a2rS0I+oLGQabJJnGXF+RYOkpgCjzOt+zvDHMmz76wY++SadEPxbHbEDceIETKxqc
	 7q/sjAri0vfMcXTo/U/z8vjB8zSogBBIJpom4XmSISL2LImgbSImqnewrVWtsy0ldm
	 9OJJGzX1Tiow5zcub1PWhyYPGovPZLV4oP/ZoN8+p7YECNwxg/tHVqZd/92g8ITKdt
	 SCv0gOwZGeF27Bf0tS2nFZgw5YG6cRX63Jy88+t/WnOP1X+lo49eYdrsORhmpq0BUM
	 iZerUVWH2kFS2R38zypBBwa3OZsFzMwsxJ5lnjWChidei4jvzdJss1Mx5EcJi/VeM0
	 HLC4gPqmi7niA==
Message-ID: <sashiko-outbox-283599@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xen/pcifront: Cancel the AER work after unbinding the
 event channel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261222012334.1125418-2-oss.patchbox@gmail.com>
References: <20261222012334.1125418-2-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 01:33:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xen/pcifront: free_pdev() closes evtchn before draining
  op_work
--

commit 08e32b6c484ec4a5875da5997eb20fce04c35d91
Author: Yuho Choi <oss.patchbox@gmail.com>

xen/pcifront: Cancel the AER work after unbinding the event channel

This commit moves cancel_work_sync(&pdev->op_work) in free_pdev() to run
after unbind_from_irqhandler() so pcifront_handler_aer() cannot requeue
op_work after it is cancelled.

> diff --git a/drivers/pci/xen-pcifront.c b/drivers/pci/xen-pcifront.c
> index b8f2921cc253f..4f2e519945e5e 100644
> --- a/drivers/pci/xen-pcifront.c
> +++ b/drivers/pci/xen-pcifront.c
> @@ -730,11 +730,11 @@ static void free_pdev(struct pcifront_device *pdev)
> =20
>  	pcifront_free_roots(pdev);
> =20
> -	cancel_work_sync(&pdev->op_work);
> -
>  	if (pdev->irq >=3D 0)
>  		unbind_from_irqhandler(pdev->irq, pdev);
> =20
> +	cancel_work_sync(&pdev->op_work);
> +
>  	if (pdev->evtchn !=3D INVALID_EVTCHN)
>  		xenbus_free_evtchn(pdev->xdev, pdev->evtchn);

[Severity: Medium]
Can this close pdev->evtchn while an in-flight pcifront_do_aer() worker
is still using it?

unbind_from_irqhandler() calls free_irq() and then unbind_from_irq(),
which closes the dynamic event channel via xen_evtchn_close() and returns
the port to Xen.  free_irq() only synchronizes with pcifront_handler_aer(),
not with a pcifront_do_aer() worker that is already running:

CPU0                              kworker
free_pdev()                       pcifront_do_aer()
  unbind_from_irqhandler()
    free_irq()
    unbind_from_irq()
      xen_evtchn_close(evtchn)
  cancel_work_sync(&op_work)
                                    ...
                                    notify_remote_via_evtchn(evtchn)
                                      <-- closed or reused port

If another Xen driver reallocates that port before pcifront_do_aer()
finishes, notify_remote_via_evtchn() injects a spurious event into the
unrelated driver, and any driver err_handler PCI access in do_pci_op()
also operates on the closed port and unbound IRQ.

Waiting in cancel_work_sync() here also widens the window between
unbind_from_irqhandler() and the second close in xenbus_free_evtchn(),
which can close a port that another driver has since allocated.

Calling disable_irq(pdev->irq) before cancel_work_sync(&pdev->op_work)
and calling unbind_from_irqhandler() afterwards would prevent requeuing
without closing pdev->evtchn while op_work is still running.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222012334.1125=
418-2-oss.patchbox@gmail.com?part=3D1
