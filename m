Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573268;
	b=Q+6cVSwKP1UdplPSlqefC/eOMZL0OMV5zKYqpt83kxjkPMxsSdlPtZ3PfBF4lVXVFSas
	 nACOX5kQ7do/j9TLTULqfYmgmhEUZSnz95slrrMLb3Z3MqvEMSBR+jeCh0VF2vpM1R+ag
	 lgEWwAfsLSHOmCa4/TlMMS3B6YMCgSj2a7dHoMFkLUTaceEDovCfU2TvXdcLkP4XroKBg
	 zQfDf7F5fp9PtAFOnMc8Kd57blIUzTivJIO6pPZDPiqhhlKBMnbslBT1N+hSpz/D/uQ2y
	 8qRIKji9C2itmdvmvqd/KGIWKTrijUYCl/8VkgnoKzLAYi1KDyg1+pwnixEULAEqSXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JYUbuu1eb2X7tSFl/+HXqp+i4Eoyp3iHIO0EiygUXbE=;
	b=3SQBiPDsz+zFYEKm8TfXM8o2hwoe2JchvH0HgZMpZXmaKhd0CiRjaK24aXjPpitcrveP
	 83sk/DBpmMVS5cvN0fSk1J4jGLIaFyv0Xqhrv0lOwqHzHVYRnIso53qY3p3R9bjIKlS7x
	 3w8d1UQTLVmI5sb0tFKsvXIpGAWe9FCSuaAVssf/mVbJBJsSKUtHitKcWMRvZ0MJ46mtc
	 boDEgjE6bEbElhVlGtvADxGdsW9mI/6aPawU3f8spCaypDxmiWfq96PhGITfRYd6tReL/
	 z9nvk4ZgbbtokY4hztRRvnX3BH6OpNYtNJSHIEKAOHOCx2Q1itLqmW+STOy1A3wAjGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEQvlZto;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0511E606A338
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 05:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0511E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEQvlZto
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f429e7f22eso36765ad.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 21:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573267; x=1798178067; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JYUbuu1eb2X7tSFl/+HXqp+i4Eoyp3iHIO0EiygUXbE=;
        b=HEQvlZtoo7m1BneqNdmHs7D4QJMjGXQno+nBTEVID8DSwmDyJ1Nr91sQRSc3gqGNxm
         oc6a1wRQtX/sMzcGM3hZW2e5Epqj7jh0cXvDn8r2bzXpbj3Ap39SalM5/zcrgSJOkzqC
         RTIw9s/4PmxOMJ+kQhHhcLpcpBt2C11zCfYOqvQEEbJkwBR5FAEgiYLxwqzqmiA8UE/8
         bx2JyFQYA7vW3eo1xwpAPx9YwKv7RVgEno/PcdVk0oZ1f6LyGjK2MgzmZv0AsGzWXk7z
         iDep6lqsF7BYj8hSE2xJZSLWPku+Zl1XbtwrwGU1zmnT/6u4MuEKB2x/iA9MJtS1eVRT
         QxzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573267; x=1798178067;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JYUbuu1eb2X7tSFl/+HXqp+i4Eoyp3iHIO0EiygUXbE=;
        b=pU+J3wOb7TtUkfBQrKjLwuAjp9zc/+BqGCzZS5Pfnsf9YzBjve0Op9uUPorkNd5AXX
         c0J/KHrkiHBmsQxp1T8QlXPcWDSzZ98VOkhak7Mwviqxr5+DKQMkCvCI9hOWHikeFJAk
         +yW+HteQwKXNZtumeYrmQnwwSHZxNuEApOCuA6m7LRhz3gtLxcmeTC0Q1ikNL0YReqnI
         ruv3rxELvzoypEMUNJZOkN2SVCU4h+ggKzEd0A0QBf7m3n1c9NlnoCs7lFp+42QlYYFJ
         G8ywD7lZ15AozEg3LUszMS2lSeQcpVLn9pJxM/nblF8M0XeaUuU+o4YdUYGZi9mdxcet
         WpgQ==
X-Forwarded-Encrypted: i=1; AL+hErFM2XGgNF/DfLQ20SwFsT5XtnUnhOw6MbJwzZdTl10VzD2cH7nF9TJD1MVcMXeWbVEJ0gjtB0ooIes=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsCMA+lS9s1oDx7lr3UMA9zzZVQkINXK51CsUSn7zPAjQwp76y
	N/rGaZP4lnUz9YPoCJzH/fiaBcEQ7Il6vLSCRG3b9e5cpdOGR74+8hMBCjgON2118w==
X-Gm-Gg: AZFdTZc895PUeIdSWLpbCaN5lqUazvkAhnk4mpJQG6kdLJaEruo6EgfR4KMkU2a4klY
	iWZta5tQiiUHoY+lI+LLIxMbQ5aHg9ElD/H1CqeRbQTyzq2dan5OF4XkgeAqd2WLc6Y8JqUwubM
	CplN9wEBq78SkK5W4Da8vvyYC0vbunnjCtNeWS5WgWL7cG6PfMOleOWT1wKTo2Vs8KHiReewH7o
	DzrXYsnu+YD4dHPjHFggZsXryVpARd3NYVBRBEVI1Lve4rZ7Y2oNxbv+NIA5KoBW3WKm/uEeTG1
	Blz4gbmpR9Dc15BewHb7hyU1QjPgfDzIdMGx0QhdruQP1sFOO/ALmK19Ps+0zhXcMS/y7HVF8Zo
	J72jv53bVinDBoWwlTsBk1niybk1pHdfVNhRCVVrPKxJXEvEwJtJF5LMjbvrFSTFYwlvQeqVM81
	BOvFyNJS6ezxY3DohDYoNMgKadQkQp5WzGupdCcoAalQ3uQCIUcMiFsWjE+6kWKpW7mqZYAIazF
	eeXGV6YRsZmBnVBw0epzXeUmFj8ZabqNI5qDWwpTuhGi9cUBDATzC8LXcRlOAxF/vN+gM2H+hZv
	YjavqkIaja3qxBUzsEO+KRptGZYP4n2cNP8Ld7RLNL5MnSzMmrdDCDOUyVDy8sdbvP9Xdl+2Cnx
	2Jv5Kuwbd/Twl
X-Received: by 2002:a17:903:19ec:b0:2f5:3ac7:deca with SMTP id d9443c01a7336-2f567620a46mr1980525ad.13.1797573266831;
        Thu, 17 Dec 2026 21:54:26 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm90515155ad.9.2026.12.17.21.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:54:26 -0800 (PST)
Date: Fri, 18 Dec 2026 05:54:18 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 06/18] selftests/liveupdate: Support test definitions
 in vmtest.sh
Message-ID: <ayTKiqFnLVqoKygA@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-7-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-7-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:25PM +0000, David Matlack wrote:
> Allow a test to be described by a <test>.vmtest.sh file, which
> vmtest.sh sources. A test definition can set the test binary to run and
> the arguments to pass to it, extra QEMU arguments, the QEMU timeout, and
> a host-side check to run after the test passes in the VM. vmtest.sh
> writes the arguments to /test_args in the initrds, and init passes them
> to the test binary in both stages.
> 
> This lets tests that need more than the default VM, e.g. a specific PCI
> topology, keep their setup out of vmtest.sh. Test definitions can also
> live in subdirectories, e.g. "vmtest.sh -T pci/root_port".
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
