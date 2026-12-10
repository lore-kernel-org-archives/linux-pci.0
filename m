Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928645;
	b=ttu/80ZmDRDSV55F/oTpmY/rpiYRSGjYbWGQGAAik0d6mWwL5kSNEj+ma3kTYftuDIe6
	 42keM928OxkEBqNOodm2WwyyB/gO8xdIFmDnKZcpeaMLQTzhe/Kyh8qRRpcz3YmUpuGny
	 dJPGsa16Zx2OJrjJPQhj6AslQ2G9I0qrSdoGK1HKn5ddT6KekQ8DXXpdRAjtGnXuEQumD
	 uscjJmygxk/4sI8R+j+fe7UUD09+Xw7O84jOsbXQnKf6GTA+gpER6LKr+S9mLxOP5N+hm
	 5DGqm7ZdYRXDDBmsg/QHcUKHmMfmX68wjNf/EQ9O21ZED1pvMp6443Kl2ce0QGWqOfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928645;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=o06+R/MCc6Pd36ssyVIGhebyIyUnEmEHnabUiX9sVsw=;
	b=M6jE87nUFkPDkUTciV4RjOyeNYZ6Tkz1xKR09/E2BzHsdWeIFEwosXQG87lsTmQwpReA
	 PRMYHckZLDaPXcyP0sBMrvo4htlfzvUCccXJTBiVeZB6/fgGYmCytA2DAor4jYxBdZBOl
	 90b5k5MBIsHJcNr3y4A6KUxrtJUa5CMM99MA5YEN6A2mDi89WQr33gNYDv+ivAfDwrEwa
	 sBm8fr6+QVr0SGJlpvA3HviR++DIitslEA2wmkG5g0/33Z0haS/VJDVwHrdNLeXiBUAld
	 ja0DO2dHwsIbLKidJa35tt3qKqgEXaII8hqpstDc1MUOl1REmFymjPOtOMIUESyfgdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=ZwXNOv9+;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F179F606A32E
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 18:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F179F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=ZwXNOv9+
DKIM2-Signature:  i=1; m=1; t=1796928642;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXBjaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:LTMJcpsAcvxaFqFR+6kdlJ/BpBWW
   wK9Mn4a1MzsHom0NL/zvbD3cNXTjchdN6fBVPKXhVJGcoRxh8BlTMourL4cBAzorui2ng0i8LKW
   5sN97cwcpGPSp3I0OUKWGknL6UxyvVYxbFdVgYj8Q1LcgdgJWjoE7bNBPCqZN4mfF88iDISMjFZ
   UvGvwMKFrbtv4agNy50uRTk+sMalrAV1KyNR/pnt6NTw15rwIO35TUfYX+yk4dio9zTIBw9LofL
   arVQf2BhWQ/uSn8mXMMbST0/RemE5hUEZ1qTFBwm2IDOCGdRXgZ1pNgg8e/yG68XVpQNY/eYfpG
   zkmT9A5hMGXW9A==;
Message-Instance:  m=1;
 h=sha256:
   6zWmNfyfLYnnB/XzVw2VHtzC/k9G+rT95xrstZmqI+k=:
   iTktzPq9xA0oGcCZahMgHTtkZUxA3UqX5AnFbCdp3l0=,
  sha512:
   2tnmXDSZ0iPdkdSlo8ovQ1ESuhTYD0/JhG/5K7zyw1kES3pLdEu0bvm9WSXG+rt0bEOhDSylwGC/7zWHDUvk8Q==:
   eJuQ6Va0qTDjVrojvRbkisaDZbvg5fc8QNORhUnRSQqpHBhLlIsK2YDgZF5TmZ1KkmPhPs52FuPekL1ubBW6bw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796928629; x=1797533429; i=markus.elfring@web.de;
	bh=o06+R/MCc6Pd36ssyVIGhebyIyUnEmEHnabUiX9sVsw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=ZwXNOv9+QsGfX+lji4h8s9IbfG0/ejPPcEAsWpXenY/0aeYCnZpUmOjUuOncMaia
	 OZFukRI8UMc5fPr/PL2KCAme8bRMSl3MRIMz4InUPDbgiiINAzMVPokeT6ui3zmHJ
	 xLcNOvdxPGy2sc6xNgt0KQ3DOXbjBTAkMm3ZHMNe9YWdzjkx43dO357EkTqh8VjF4
	 3lUVZN2xoUUgIZSmXkzaQMKQxZoatNIFAYCQN2+pDIDPpGZIeZxDhHSMIsjAWtxpR
	 mCyQ5FfA4o8YtOGRl5uxr2c/YZHv2FoURhYvHXb79Qp1GZqoZQR6MNNf4R+KFiXWA
	 AMUpvsHOas2D+UIzXA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MyvB8-1yNM1f20vK-012qz4; Thu, 10
 Dec 2026 19:50:29 +0100
Message-ID: <4b6b2879-3a6b-4d6d-90a2-28f6d930d58b@web.de>
Date: Thu, 10 Dec 2026 19:50:16 +0100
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
To: Tony Hutter <hutter2@llnl.gov>, linux-pci@vger.kernel.org,
 openipmi-developer@lists.sourceforge.net, Bjorn Helgaas
 <helgaas@kernel.org>, Lukas Wunner <lukas@wunner.de>
Cc: LKML <linux-kernel@vger.kernel.org>,
 Alok Tiwari <alok.a.tiwari@oracle.com>, Corey Minyard <corey@minyard.net>,
 Corey Minyard <minyard@acm.org>,
 Mariusz Tkaczyk <mariusz.tkaczyk@linux.intel.com>
References: <ead68bda-130e-4fad-bfec-2c4199024a7b@llnl.gov>
Subject: Re: [PATCH v9] Introduce Cray ClusterStor E1000 NVMe slot LED driver
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <ead68bda-130e-4fad-bfec-2c4199024a7b@llnl.gov>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:rRU5nC/8QMxAzaL0egdXQRzJmMpLHiIJN9R9UlZOQmrEnhbne4y
 6V78l3z/TemBxN+Tas2RUx9BR+UncZhn0dOoX/BdsNOnvrBG2osKGFZ1aj4vEGX+Zh8qeOh
 O6OY2BLpaZiFEiKdzv5dUTwrzaiM1UJTltI+lqBSJ4MJjsQw/34hJBzkMvjxcMkAHetgI+P
 tPMx+m2OSwZG/F2jUrS4g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:L7obX6V8FxU=;JPQv1UuQkh/IGVqlJILQwV5qDJF
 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
 lcs=

=E2=80=A6
> +++ b/drivers/pci/hotplug/pciehp_craye1k.c
> @@ -0,0 +1,687 @@
=E2=80=A6
> +static void craye1k_smi_gone(int iface)
> +{
=E2=80=A6
> +	mutex_lock(&craye1k_lock);
> +	if (craye1k_global) {
=E2=80=A6
> +	}
> +	mutex_unlock(&craye1k_lock);
> +}
=E2=80=A6

Under which circumstances would you become interested to apply a statement
like =E2=80=9Cguard(mutex)(&craye1k_lock);=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/mutex.h#L25=
3

Regards,
Markus
