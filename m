Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501929;
	b=3hF7vv/KH7REFiwRA628VmQn4J99/d7SEj7wtGzzCZrnuoFfxShoMt99uzWiOVy8MX3R
	 2vL1g477H0zKLw/PDlYnEptk2VnaCup9jDH/M5m6k5FPjY4lIKSI7Yzsp2uIBEP/C1+9X
	 fbz3KK3mF2np4WVYYZ0ubzxUlRYydmJR5NZSfUko31GEgnOam0L0P9gbZ9IfrHLnIsoyW
	 OAJZaedcBYLUPl0FoSqc7kifXgBhGV7keJlfjRGjYUCGvE+UK84GlfrKsTyLZlu6KM131
	 6RIXAser6+nMZd26UPpyYlrsCznEWLupujhgC1BDaBUGZUrhCvXukdoWaX/4/CpL7aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=hoYZYZo+kdMiuX6kCk6wrdfECbvYSxoQtiqmGcUN/n+8tuxbix3qWfdDbGHJKqeUgIPM
	 LJTDmN/y8osOForClyTWICxw6iAZbNJ7fgf00//zi9NrIpv8x58K3OjaPygl1sVZ7Pq1C
	 oV5Gh+ZMeNKt9LDqIk8kb59ox+yF9bdkUFrUP2M2zGTNAxD4bAAFzscK5PS1J3d7ZN3Kr
	 bOkrsBEfZUu6giWppP5/Wecr394kT1iCGG5yeXhfKN7FfXNUNVDdGEWpuUOBmK3esuUjH
	 XVlW7ioeZ9ISTwGPUQ1oKY0gors+BYmEaTrNxDEQDnLNmwCJ9Pgm0DwBxV+CamU3Hfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D01D606A32E
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D01D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVpxd4i3
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso312130f8f.2
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=GVpxd4i3Zw9cf0XZeS15TCYj5ETymDSUlNXgmGbBbBaVwr9ccAqwk3jp7dn+RVtMOf
         F/c8p1o9vOXtUJ/2bLTXXqAaiI3ibCkB1bs3qY1pSlthXidfSjBrwaNuaFo/axRs8snI
         XWabtWwhN4/3YkoRhn2xw4s/IAD4ZbNdt/8f7oD+WQ4pQ0MZXvAbkQVo7HfTA0AUYI6L
         ibU2mMgOmpDOoQ3q8VDjJDNrW84AwPire/dDGx+hctehrwPfHY267KevSzl04Ay6t8vN
         VANKkryFFNxleRvTZJ2ZIyrogCBGZxmq94Pdn0bqgeBFiCf8Sn0Rck4bcoe+XTbt8Ihp
         yhHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=Dpg33sSV6YqcIF0sVK8wAKzGofoul6ncWNkq+wj8mRF0KfnQia2f8GuxmOdL2I00K0
         YFDHqASWyVuW0DQLM9AhmhKx4lz7IE3nA4LcNZRnTgfEu+7X90Yd6/ezrUKfwcATNjIp
         o+exsBilVe4qR47/IuNtwL/VYAP0Y8F2tpuZ/8OK92dPwplzEV5796qxaHSQrYbzvakN
         bDfF1fDnKRCuzXYR7EnwIRGMujm+98z6dCV5HYc8F1AX27WHX5syOtt6ha2qziZagY2Y
         GIQzz5XGdSKUE0FBR5UfAwADHkZQb6jTr6fxAItYsT2I9khJCaqFmcJNxvAeWCxKrc80
         AI6w==
X-Forwarded-Encrypted: i=1; AL+hErFy6swmP/BhfmwkfVQOURa4SMojK+a6vzv/xIch/iS3/erZ4C7e+4tfCcZxahLYKLzQTGtkXZxLEjY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9B5s5qoQxJp9sxvw/O7yXzjjf8k+gDKRsFJGLmq/oKVytkura
	lhr2Ty0TVqprIwWqigkp7tjzTfZ5k7uuj+Gl0lptIpiev3lD2VQQUm+P
X-Gm-Gg: AZFdTZcYfOLes9vaFUtypEt3lhB/rFdfcA4X+KTGf88acXnvfy95jfaS19V67w1Zu4H
	8j3f6rJtXHCoSJ8ehERFnK++kc/QvAqm75WiexEjzfrFvNKqko08PIvFmUYaiP2+2/2UkBmr9wL
	SIoUMP+TfSeXvkD8lW7CzNMKGlAVGYrygn/GV/RqLPBcuqY43FwtN3dvH51WMSCkn1UGsIvohIb
	fKVPpDvJTRB2SxMmgQLFxctkkWpV06naSy1+0/wucaQtZNAJEFFXsZRV9kgsEgelFdNPOXn3WFd
	JxSFqRQJwNTw+hgXb3haWdUm5pvSfMho0jRZDJ+r/wx0+cF2W3fiKBIsWx1N9zHWt2d0OBk17K9
	zQxTWUETlnynPwsEnO00WMMkeMBo+pSuHYFgbX5iO19JyVhh2POcGQ/u0fQmAWSgedclXxO6b0j
	1edSevP3MUjRuM78nl3NKHn13c00ow1e2f7zphWJHmejKZ3BSkVKvkUUBWh06bdeHPpzTIg0nkz
	IBAlawr0a3SCSwuJtg2POiLPMoCpzGSOu36+Lr+IQYWUcY+0Ng83kX+NYJuOLwoYdy4UPPYXL4B
	PyXRLdP/mQ8PbKXzK0WdLA9aFe1goaCbmUQREj9ESgmqbgjq+h2NDlVaoezBAqwXG5vSe52NZpw
	CZNZJiUYaHiS8YC38pOWzuZwPg05w0RzKhuGqync+BTWZpcOBv6YZPyr7mqgRHa9NhynZbEmOIH
	YyyjkSys6xalPQWw==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


