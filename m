Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009858;
	b=xTay0gjSuhIp2sJWJpXwkU6lwz3sM07Rp+eLVVRnhfEZl8ChpeiqovcuIOOFxhOMlk6z
	 vYgWaDWzz3e9Voeadl2EzHaNXznFzeETu+C3HsYIx49QkMm02pWoISKjh5ikSp0MkJ2G0
	 qziggeyqfJWBT7Z6Y8/0vHr8EBzkp/EY4w65uEBmn0IYDg16XxP3sk3xXZ7G+HCtTWRJe
	 JkKUCDCQij/lsBzcHbaNP9HVxKLz4k9gtVlfIdRcSyYaRzwa0LYmZ0poqx6ePT4Vpekjo
	 fUOMVefIxOAIjjZmRzyZ6Np3kQKD0X5bAXIz/qJW9OK/CvO+BhyvfzVNwf5nkQ5eVAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rMAMjSexYsaHM4dIY1GjPUe3nJXN42N2+4M5BJ+jbdI=;
	b=tzyo/nXepATzSr67/WC6SlWpPh784N7fnSzpmMaG2675XoExwkHbQvT7s/rLVrHaHcmn
	 65Iz/kbx93jE2R88mpoEQnze03y3uh1yRx9nJDw7X59XUYsNNMjNeP+WHpVWVl20mmSxw
	 Hc7LIfy31AxH8ti1al1ZpnFEigXb/w6hbn9PkjlwS39PH2tPUI7SUN1e3F/6xm3xSn3Ow
	 o3vPyVYXy3CyDScDdVAPpEgdJyOWlamcCMWMrE2/xk8CcMSilxippFaRHhQB0VD8/5MId
	 bta+HT0zWucjxDBYNRI6hv4JLj4XUeNJ8XlA18TUfFhU2J272iKTS3ajKGvOTWQJJNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcdBxh8H;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415FD606A336
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 07:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 415FD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BcdBxh8H
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b957ad05caso162570a91.0
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 23:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009856; x=1798614656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rMAMjSexYsaHM4dIY1GjPUe3nJXN42N2+4M5BJ+jbdI=;
        b=BcdBxh8H2b37vK83UEh1MYyx24ut3oUrZ/yl7yYK1P5exnJw7h1+SHMj5J87i/6/D6
         qFGOv0d+d004LpFQ5RZKQIcqngDNGc2JJPHMpmobWjhQgV2hC8l6wRnACB5yXwpBt9pm
         S6D3V6z8z0ZiVOrfSwF3ZOptCkmICZU/xBtziJSQizfNXxNNo5ddyPMghzqeLrIdUA8g
         8j5QGP2VdQgalTgwM/yJKB+H2atXtLwKU9H21BpS43cMKF+GpqUvVvtLIckOqOz9nskK
         2ne2ylTWY8P2dNcrsj++w756ou5AKHLsZQ00u8olrmB1IaBr1ghWUPJ1S8cdrKlXHCzf
         r+Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009856; x=1798614656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rMAMjSexYsaHM4dIY1GjPUe3nJXN42N2+4M5BJ+jbdI=;
        b=hY7QJ7AyrWqiR5KV5RZ1qjwQYMp/McKokKnNxEt2zk/Goyy3/GNYyPV3/lzOWakaH7
         3g1po8BA9OR47IK6Qtvnp8VMdPNN9XZKgIvPbvozVlZ+WikMNoQH7kxzq1ZEr9klqNxR
         zqeJ635cqrHjJ1jphX7Fm6pgr2LrDLUsPzH4ljrpXtlL6nMRwqpyE7LKYmLYE9LP4ri5
         unqNTu0pPK4o9OH+HZhly1s+4+UKgzZsoMKaJGTeZMDNgifRIvIzV6DK9JZa8cVxhLgj
         krWEZKS6++u/o1MHCB9T9EEbnOsmjqMk7VWOnBg0hyy6VD355clb1cYbXL9duG6ep9KL
         6VDA==
X-Forwarded-Encrypted: i=1; AL+hErHkCRGUt2p0lRdtAws0vxQbmf9hq8/RNOFBBLGI0FyFqFg4l4LUUkIuITekJWbbs+dX9rndU/+2JMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYZ0kacfsdmVmCEbtBjAf2bzkPrwwSjEyEOpzq5QLnwXjP1PJP
	WV7EOwGBwaAMg0tyOkZvOajmgDJkgcOaRxisb4XEbnm81Rg6hacAxtM/
X-Gm-Gg: AZFdTZe+Y+l1j2FE6HbXixmjiK2ptUFn0qdOckAI236tIu0pUTpMIA3Vk6qdwAJfa0Q
	EM8fjuUiFbUgvOzVbIpAXWdrE03WqQIHl/cM5cFpd9kgyFRb0AQ0OWnAi+bObPRsi23LC7Lh/ZZ
	ObLkKJUI+vkcLRSRqxRkzF+SOdQJOVRQlAYSc/pPZChU5kVEBViUjKW5BQMi6s5OA4sdIUsqJ9I
	CVwfLrXr4LqSoDhRfhLYntCQTYcE37r1wBkmB6Yvdc5+VnwT2pYBYTaxtwfTPnd2XF3Z4oH2xH9
	U5hESIOJcrbfmgmXPp+FKNAgHMSP85YxAnSf+75npKXxbfSmTwY8qRtPqFYQYxXVPnCQcsyzfu2
	XK6WVwSQSf7B7QX3ounPVjwHCKeyn1ok4+5uAPMBnq/CEFxGGvGBJJeF+ycyrx/SETSe51BYzdo
	DVsb5PG2V+ELx4dPYQR3vtCQtNj2onwLRdj2tphKWsiEjVQupmOEtArvHT1CZg+6NpaPsyZnRxa
	xkITJH8sYQRfYPbArLjFiJBC+kewoPuryf3c770//I9tfTmtF1da9F/DguO6tRyJz8OeKJZdyV7
	CzyUF59sYnegvJburbzE4SJNxv9HyX4vpiZc2Yt4KA/B5ro6mcglVCVGpw6OM3vuIrh3x8suF9S
	wiJJNkTdv/BEDw4gSvvhl4AyGqV3IQv21bkdHeTHI+0O7v3qqPXMr7MrBYW5j4xpKdjsQzq3ah5
	8cIw2CjvuYRpcH9H7pspYYgUYhTonydecpBSPo3I3bAdYoLsMWxe9ojBStrdYq8CL1Ls4rlAHaP
	oedhw6FmD1vzLgYkjgM2ETrVg==
X-Received: by 2002:a17:90b:3b8e:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3bbbc0e1267mr6270323a91.6.1798009856492;
        Tue, 22 Dec 2026 23:10:56 -0800 (PST)
Received: from cachyos-aura ([2401:4900:6877:cbbe:2edf:91c8:19fc:29d3])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm18588763a91.10.2026.12.22.23.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:10:56 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Lukas Wunner <lukas@wunner.de>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mario Limonciello <Mario.Limonciello@amd.com>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] PCI/PM: Skip the suspend_noirq config save if runtime-suspended
Date: Wed, 23 Dec 2026 12:40:46 +0530
Message-ID: <20261223071046.7311-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
References: <20260923022511.24932-1-navonjohnlukose@gmail.com> <CAJZ5v0jDYcCR=w3yoFtcwsHZAy4umHJ1-8gYW_Fifg+o8aeFWw@mail.gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 2, 2026 at 4:32 PM Rafael J. Wysocki wrote:
> But if they are now allowed to runtime-suspend at least sometimes, it
> is better to simply runtime-resume them upfront during system suspend

Tested on 7.4.0 without my patch, and it works. Over three s2idle cycles
and one full hibernate, the config space of the driverless SD reader was
the same before and after, and the reader and its root port
runtime-suspended again.

The port still reaches D3hot in s2idle, and S0ix residency is the same as
with my patch (28.0-28.5 s of a 30 s sleep, three cycles each).

Tested-by: Navon John Lukose <navonjohnlukose@gmail.com>

Thanks,
Navon
