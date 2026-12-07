Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651427;
	b=4hw9lPJVbRuQ1GScQdrE2EUqAh69bZyQzu0JBr9k5lTSnczseo1NR5C8Ws74sQr8CzUg
	 jazUGPTGkFeRAjz5LPaYRqivpLGkfJhginZ2h5JayQlPKRmD9yq4Wmef/ScZ/mKWHIUsK
	 vUYQOmcpZv5Ndu5KfZHRu7rfwqHhY1LY5kQhmiAfPqyHu6rgSvhQx/Hdp8mzgr2+haOgP
	 Pws9C3xk4+w3VsJzNCM2ptvOcMciUMMB8hqsT0TrqhlB66bteUVAeFzfeDiyNcLSJak3a
	 yAD1FPWe1zAaw4TMIeVyeOUYtu5pjG5UtngkjhSwGM+fpuXCVxBdaKeQ01s5LvRaFTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=h/zHezuKuZwHnpLOqsMcYv4LLjRH30W4081CcSXNOU8=;
	b=OgDT69SM5tXTEe9JN2fD1n1upE1V2KTkwhyN/B5woVP4AUfwGd44Zr0+IEIT6Uxh/hHl
	 1IcCqPf4cNOMBlFNzb9DMV2/XLCyLdtgpDw+68IFZm27aTB3pQYMb+Z2QvtHZbz/8ZFUI
	 3pupx4aVfSNjOsveCYknba7Ht7YTDrthZTSvwe8snRxJFNmMV0FH746HM6xkcil7y/U44
	 tskKl1hz+HuvDzTkMb3i1Pp0xGmLIyGf+whaw0mMmqqJf6Vw6fQY99wstUwWyIZQGLVo4
	 RYWafQTmZTs/ec/XTWvRFpV20BlQP2foRc1X0WLxxAuHaoQQG7fwm2bkzcFqouowqPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=fT2dw4I3;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F2E5606A322
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 13:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F2E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=fT2dw4I3
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9495d543b91so207191885a.0
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 05:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796651426; x=1797256226; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h/zHezuKuZwHnpLOqsMcYv4LLjRH30W4081CcSXNOU8=;
        b=fT2dw4I3mSS9GMghWmF+lmf1CLOKS5tpPoO9gErd5U7uFkLskgXPbne+SUqhLtorr0
         IwCvNLSq24B6HhPOJlm4dAJ1UHN0d7hQGJA27QyqnZegPZSCwTfGWiQi4SwoXHHqL2AK
         wMcnvPkWq/oNTrBSvP5zhezzPRO1KzDgKhzaU5PDNd68bkVRcehcgdAzLrGSVZ7iQuvF
         3vFrkz49Jrnuj6/1CsqPgStL1CWtsYj0fBi3+XM6qPNqS3BUQfIF0Wn9VA2xZSNJegTB
         rOweTlQ81MvNOguhudU8BWBLcvKlzAD2QHCuHON/cvMFgprj3IxIBNpURCqUtg1nUDbw
         iWPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651426; x=1797256226;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/zHezuKuZwHnpLOqsMcYv4LLjRH30W4081CcSXNOU8=;
        b=D/MLicJgSxnIkW+piSWMUBxwljql08qvWzi/zu/FTy3urFVf8PgIJxvqrhqhItPlxK
         spLp0p6zLFmJmef2FQadnhYtKjK7jQcO0ms5fET1yR55txlwgWuu1iA6T407vDGCELS5
         unCPunZmFLVZBWuPjXL6f1FD3xQQBerwdaHP9wKtcUjP8/AiuHgw2k+Yoj7Fvig1gM2i
         IEkP9V+XFj7iSmwWsW94KYRHY2rB3htBiXD0SqjsmUy4PnGzcI9PP/g14nS/Mkh6vPVu
         4IUekBeqdP6XpuL3Q24x5m+glxnFsHKp/LU6dzU70Uhlfk4z3vU+szLEgoY5Tw69BElZ
         0Yuw==
X-Forwarded-Encrypted: i=1; AL+hErG2cChievBtJX7J/DOUOISZjFPprdjCIgDPFZp0Fdoh8u8uQsGHayq5UWe9bcWEmVLG0zVgN6DKPxc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5pV9EUgvSE+OSxj3YkWTMIQG2kXQ6z0Un2ioKi+UWK4JM/g1v
	HjngMmhULavwerYOFSck2eVTBqbUjmWj36PfHOPeh/a9BrlAftotRJWi0Ye7UAJRO8I=
X-Gm-Gg: AZFdTZfVBx+9Y8c4bRI2QNPWJNeRn4Ug28BOCLlZL0qh2cP1MHdCiQmM/y8D9eI28Fh
	MROgz4t1PggVqWKzfEZlq/CDLx1RR/sSJikbwRkdgS0vCCRg8My140LabbXZrOHoKWZlAX60g+M
	9QheJGvMIx+0V9NeQkv862VtixS+PB25bv6VV1Gn8xynztypsv30KgkHELAc1823uubdvOBxj4t
	WY90VvsvZKqpni5pqUlXgoPWI32kmzqlTZ6fp+S+fZuIis1vgNnc4CMr5EoCD7jcanbpijmAAK0
	TlUZYrL7sittw+inKJkDfXcHrLfbAxpgRY9gT93btyH2ltLt6XDi/gf1p2DTCYSEE+hoV9Itd0I
	P9cUSMes4wjbUYLrTJINec5y4k1Ds1tp/V5ra9suSDzNkTL5jMImHQGEW7m8lx5jnu0Xxarnf/N
	WZtpi2Vno6o4no3QxlEihijDERGrkTp09BVa8GspQL+UmNP+m43GSH7QzWgKfdPbWjh+VaIYalk
	StdyeAAfkB1Skr07SYVIk4AeHGNpPNWihsFmLONXTw0dStEdASy57aZXgvrqZSpFolNsBUWV0K3
	yMhpRD+PYebVaf0B0rrZot9gNYpgeuWxZZUUxK/Buj61GKTEV6M4mcVycCTxTH/tD9Yt7jcrSQK
	cpELNFc87
X-Received: by 2002:a05:620a:1b8e:b0:949:7893:397d with SMTP id af79cd13be357-94a82793608mr1530777485a.23.1796651425976;
        Mon, 07 Dec 2026 05:50:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f627esm932861385a.33.2026.12.07.05.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:50:25 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaZ6m-000000000h2-33C2;
	Mon, 07 Dec 2026 09:50:24 -0400
Date: Mon, 7 Dec 2026 09:50:24 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Reshetova, Elena" <elena.reshetova@intel.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Dan Williams <djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
Message-ID: <20261207135024.GN1074888@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>

On Mon, Dec 07, 2026 at 03:52:34PM +1100, Alexey Kardashevskiy wrote:
> On 2/12/26 00:32, Jason Gunthorpe wrote:
> > On Mon, Nov 30, 2026 at 04:18:28PM +0000, Reshetova, Elena wrote:
> > 
> > > I have a question on this:
> > > "Independent host audit must not change guest-visible
> > > data; current CCA has no separate host-audit measurement operation."
> > > 
> > > TDX is the same, i.e. there is a single command on the host to collect
> > > measurements from the device with a supplied nonce
> > > (RMI_VDEV_GET_MEASUREMENTS in your case, TDH.SPDM.MNG
> > > (GET_MEASUREMENTS) in our case).
> > 
> > TDX is not quite the same, RMI_VDEV_GET_MEASUREMENTS requires a realm
> > to exist before you can even call it, so it is impossible for the host
> > to get measurements at all. This is obviously broken and ARM will fix
> > it.
> > 
> > TDX at least doesn't seem to have that limitation, but it does have
> > the issue that the TDH.SPDM.MNG always changes guest visible
> > information.
> > 
> > So the TSM driver must block the host from calling TDH.SPDM.MNG once
> > an iommufd vdevice exists, to prevent guest corruption. Intel should
> > correct this so they can have full host audit as well. I imagine this
> > will just be some simple ERRNO return.
> > 
> > AMD seems to be similar to Intel.
> 
> This "similar" confuses me. On AMD, the host calls the PSP for
> measurement for itself and for a guest (and there is an additional
> guest request for the digest), nonce is generated by whoever wants
> the measurements, I will need to take care of a race (because it is
> 2 requests to the PSP) but other that that - host + guest or 2
> guests - the measurements fetching works the same so existance of
> vdevice cannot be a blocker.
>
> So, a silly question: what is that exact guest visible information
> which corrupts the guest if the HV reads the measurements and
> changes that?

AMD has two messages to transfer the information.

The decrypted 'guest to host' operation to read the interface report
bytes itself.

The encrypted TIO_MSG_TDI_INFO which carries CERTS_DIGEST,
MEAS_DIGEST, INTERFACE_REPORT_DIGEST

You cannot allow any host operation under /dev/attestationX to modify
the three digests in TIO_MSG_TDI_INFO. It is the exact same issue TDX
has.

Given the guest can legally issue TIO_MSG_TDI_INFO at any time, there
is no locking way to fix this.

Since TIO_MSG_TDI_INFO can only be issued by a guest, you would enable
the blocking of /dev/attestationX when a vdevice is created, meaning a
guest is going to be using TDI_INFO and now the host is disallowed to
do any operations that mutate those digests.

The FW fix is trivial, just provide a bit to not update the digests
that the host can use.

Jason
