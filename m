Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243054;
	b=LRQSzflsNtpT5AM1Lb9WGFs2p/BDIV/HNnrv+NxA3f1xZnuiPOWW2EyXIW5E/trPXTY6
	 X3oJnFKcX0lN1MNGw1zeQaoX2DLcR7rDYAHBLfYCHxM93vxjgdbiu8JFa/ayxDB/Oy9eU
	 RIkMa4H6w0mowDaV4/ticReFt/cckydF46qPfIM+VsWG2auNQlQZCbgCZtzl0TuvmBCoF
	 g/5E4CF8Untiign0CJ/3I+4y+uG6b/pOLIAGB+qKwAud8O0bb48/l3DhKv07T/E0lANAE
	 ZnSzYJw6iTj4Oj2aA3d7hyK3RB5Rd/ZPvws8iwqqpFw4CzPtoNBMjmhgYixCORbANSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243054;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=dkpsNBM2VtwmK1XCrNsqxFaMFI2qhpw3XS/xqiiEms8=;
	b=Gxj7ahiaOQZfbqXkIJncjXiFnDfa8D+JVinp/qeCdkZQg8zcsBINZ1hG/haxITs8mKcw
	 OiYQFFw8dxOX0cYr5CZuxIOFYGwmENdCXv7kkfLzUdKJtyz7La9U9UbcCrMYZ7G1om/j3
	 FD91yw828+RYqVYF+tTUvHeYvmLWJd1Nv6pY0ZU9GkoBC7C2HVS3mWHdX1iC0V/1HgsQl
	 blxNchy/NO7Zon02a9Ck3rd8e6zFXiOY9dIPXpj+bJWMhL+byDrXNfuwihq7RpLxeXo4L
	 BdgCGYkUR9ed+hZi2+E3ucEhjFbMophNwnLS3kRUJSYxR3SIdjrv5xBzSNH+f0v+v/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oh6N3EXp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC09606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 10:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oh6N3EXp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE6091F00936
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 10:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243054;
	bh=dkpsNBM2VtwmK1XCrNsqxFaMFI2qhpw3XS/xqiiEms8=;
	h=Date:From:To:In-Reply-To:References:Subject;
	b=oh6N3EXp9qyZHJD5WRkg37YK8kG72Dh7gM+qnJLel/4l17o6/aHkPou6ZMV0t+KOy
	 9JoXxoLcUMFAOZe/MPDirQz5O23IGWfHiSPuRdeU+pCtuWqX4Xj/i+YDfAsGsZaOLl
	 nxProS3skMp0kbyINlky4tvn3om39NXcc5netc6QKeGcSVeaEUZlnEkqsTRdmriLKC
	 BluObH7dUP0Gkxpy/B2PmJj2MxfZ89KthCsbDo/xfSm/Rodx8iSKOsCdzwm9qh1wzt
	 YiW86sKH5AQS/39JgOjZQjv+b5JzhR4fdf3ubwbFFNzJYnhzJRlJ9jiXSjDwhHTkJH
	 wcnNXuu2TInrw==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 60EF5198004A;
	Mon, 14 Dec 2026 05:10:52 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Mon, 14 Dec 2026 05:10:52 -0500
X-ME-Sender: <xms:q8Afa6aACIQBWGFLeCxki5Gp_gkdtEmlGTEq-ZbOTvcjLJzA55T2KA>
    <xme:q8Afa4O-ykNv0QCxmAb5MBaewFN7V3GZitaJA3srPXe8v8vMJBAxLjN8tHDOrAvCX
    mVach6DAmVtIBljuB8SZ269Fzc6_isbnk9L9HTyS22dk8rc3nHJd2wX>
X-ME-Proxy-Cause: dmFkZTE6QSHdl04LL9Hi5h7Avnc5lpwQir6EzbkFYw6UjxcucYyRpiPyI07JFPlSOz9/3v
    tJF8mt8Iw01KNE5mIBxP7VHPKLXsIJsnBrg3zrNtavWSr1IR43ZhUEoOSCqYTVAw1tuRPb
    DsCX9qaWV+O4A6xh9tgRFLYaJxT0PqlVMbN7+GeZKcOyjZ0p3eAyRqaV6zNsX3EiA98yhD
    pvp4bAEqjkhgga6H8guf58zog5sGiEna/C5MLvNo2nX1l1OiZukS26pM6d56RKjRjixd/j
    t9/xRqCWXEQ17lPUpWciBJQO0WNdhC/t6ir64itAwsf9Q1d1i9RuczV9/8RvFoWKKgoFtJ
    EyQfKxgONm2LA/rxCRriwRnG6i1NTGpnQGwM5K+reIjlhghFQZEXkYNyAni5L9KAYJ362b
    gNAda+SGMsvwVts6twVM2Z8uE8Oe6E/jxzpgF0ztw7qK+TLjMpIw1b87fVAyh5u9v+dmNk
    Fr0AtjT4Eef5s65Sw6HAgFYfxS6nosODEGwnEUJ0VMRrOcvJjrg23pWkqKet3cC3kwiiOY
    zBDa+ymigLONcKUTFNMv+GfxUWKGbnROjCdQebRFg4OihxeKFLc7Zb8NGUzyjJvT+2Wa0/
    m4Fa/pTxgGGcZTnXCj98ustxiDQQEr9AOfWZSf4lpZS7OQOAJzDoJPsH3VCA
X-ME-Proxy: <xmx:rMAfa-tPfz1OyaqClc8FgU9gcx41aGdH5Uwn1x2DNxX1enLwjA5lnQ>
    <xmx:rMAfa3wUPqWUeECVMrNwpPRDLud20HgDXA6-61BLP95LCGOr0quD4A>
    <xmx:rMAfa47Tumcfdoo_ikEPjZjRv2ktA7Xjhv8HhLmrjAxTGrKy64wQcg>
    <xmx:rMAfaxWfV-HDtGhxd6pUGaDDxk6t7TJtx2BwH49tycccDNB3_N7U5Q>
    <xmx:rMAfa02iFb3PUBUAhtJbsIvJ49hp8po_D674iQbLzIhBgH8zv21jsElV>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 682B22F8005A; Mon, 14 Dec 2026 05:10:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Auji5l6G9xUc
Date: Mon, 14 Dec 2026 11:10:17 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: sashiko-reviews@lists.linux.dev, linux-pci@vger.kernel.org
Message-Id: <b89a25c6-88ae-4370-b506-90ed9eccc4c2@app.fastmail.com>
In-Reply-To: <sashiko-outbox-268227@kernel.org>
References: <20261214093541.2800-1-kaloz@kernel.org>
 <sashiko-outbox-268227@kernel.org>
Subject: Re: [PATCH] PCI: Runtime-resume the bridge while rescanning a bus
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 14, 2026, at 10:52, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] pci: pci_rescan_bus() ignores pm_runtime_get_sync() failure
>   before scanning
> --
>
> commit 26f8cd5b2142d7c8f23bb8bf89bacad5b983ee49
> Author: Imre Kaloz <kaloz@kernel.org>
>
> PCI: Runtime-resume the bridge while rescanning a bus
>
> This commit takes a runtime PM reference on bus->bridge across
> pci_scan_child_bus(), pci_assign_unassigned_bus_resources(), and
> pci_bus_add_devices() in pci_rescan_bus().
>
>> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
>> index d46c356871b27..589a4cfec83e2 100644
>> --- a/drivers/pci/probe.c
>> +++ b/drivers/pci/probe.c
>> @@ -3518,9 +3518,18 @@ unsigned int pci_rescan_bus(struct pci_bus *bus)
>>  {
>>  	unsigned int max;
>>  
>> +	/*
>> +	 * New devices are added active, which needs an active parent, but
>> +	 * the bridge may have runtime-suspended once its last child was
>> +	 * removed.  bus->bridge is NULL on an SR-IOV virtual bus.
>> +	 */
>> +	if (bus->bridge)
>> +		pm_runtime_get_sync(bus->bridge);
>>  	max = pci_scan_child_bus(bus);
>>  	pci_assign_unassigned_bus_resources(bus);
>>  	pci_bus_add_devices(bus);
>> +	if (bus->bridge)
>> +		pm_runtime_put(bus->bridge);
>>  
>>  	return max;
>>  }
>
> [Severity: Medium]
> Should pci_rescan_bus() check whether resuming bus->bridge succeeded before
> scanning the bus?
>
> If resuming bus->bridge or its parent controller fails (for example, a power
> domain callback returns an error), bus->bridge stays suspended.  Continuing
> then issues config-space reads through a suspended bridge or unpowered
> controller and still hits the inactive-parent failure in pci_pm_init().
>
> Because pm_runtime_get_sync() returns -EACCES when runtime PM is disabled on
> bus->bridge, pm_runtime_get_active(bus->bridge, RPM_TRANSPARENT) or
> PM_RUNTIME_ACQUIRE() can distinguish disabled runtime PM from resume errors,
> drop the usage count on failure, and return bus->busn_res.start.

If the bridge cannot be resumed, the scan goes ahead exactly as it does without this
patch, so a failed resume is no worse than today.

pm_runtime_get_sync() takes the usage count on failure too, and the pm_runtime_put()
after the scan balances it. With runtime PM disabled on the bridge (-EACCES) the bridge
is not suspended, and scanning is the right thing to do.

Skipping the rescan when the resume fails would change what a rescan does, so I would
rather leave that to Bjorn. If he prefers PM_RUNTIME_ACQUIRE() here, as pci-sysfs.c
already uses, I will respin.


Thanks,
Imre
