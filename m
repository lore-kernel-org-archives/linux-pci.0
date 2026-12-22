Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797976080;
	b=uNu9yCDFt+IWCgZJuGHOC8+DBO2ML6CzHOgsGcv9072pt+XvYOr3zGdJ7GM1Qv+AM06h
	 M2vH56qMY88Zvyw9wa9P/ytGcU7m4RkdWptBLXzDLf/YKX5g8uTsk5Ruf/DQ3cSo8EmYs
	 YsOwHN6GSMUStlzqfRFZdOYHreaMOhYSJlaU9EUUYwCk0twOsqW3Y8+ujk+Slh16s67Rp
	 hgv0++3g+k6Yt4+53E3+nyTnT+PXG/6c6Gq2e4zdqVSuCVzy3maqaCDyIddhsGnSAGujL
	 uURmi4WkVKEkR3JmYu1oB/tXYG1JmbuV6l/em3iwaR5SScjLqnn1n+p4cry/fYeqa8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=eW+Q1tiVdgTweD3rDQFh+NHbSnzeaNEolDQM8sOZ5nk=;
	b=M4luI5dCy2ABvUtSIUQux1pJoHAQrjegH7RKT4IYUH8lAHV2TUEz8MJAmnYWifIvhDfT
	 DNlFI//bUcOGNC8tSlT0dpV53LgtQlVV3vJdOVVIHJmUDcvmuSiH6UzmfMFOB31ATxcCu
	 1+pPfskPSd5VNx9sPuPzwymRHXNzM1PaTddgSxCtBsIx2fvfodFdcTt9jX3rWRsucMnzs
	 jQB7iXdAIqZl6ggCDh7dHvepN319duS8Y3makyqHX2ndD4URpr4gR9mXM7QO6gxL+Oi/a
	 e2CSfUnArB5OOvKsgU5bck0BkOO7yiqNan813rJ4tlTtVPme1ePPjoP4sItKBMvr/4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfxPpjya;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F133D606A336
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 21:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F133D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfxPpjya
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3c3506ec257so3691991fa.2
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 13:47:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797976078; cv=none;
        d=google.com; s=arc-20260327;
        b=M9AEkdIwnhizJLm1AkG8udjrdnOUdikzXCqUHzVf7WlUIXWYTRVwBf887lXbCqDwNb
         AE/TyMsz9GH+UOKBxKD0ozCMD+sMofMhbEaQfU3D119DF/FZQh8fzs1aTXZEjHsXQaen
         mn3XTCj9ezExE870JQmgbdsl7b95jxmU/msofMGbKAPbWnpWc15v+JuUEUbJ6IzQSnOA
         7ENm1kINOkXoMD58bvTUekwERcm2xXu2CxLeoHqrlyJDyPQ6L8KhwJJyfKUyP5o1YZJR
         KB/1RHt5Ph/o7gO252978hRFRgJllubih7+yvPPX/3md+dyp7anJhduE41iTyaaztZgh
         FVVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=eW+Q1tiVdgTweD3rDQFh+NHbSnzeaNEolDQM8sOZ5nk=;
        fh=SFr6d93uLc0kS9w/GnNdFAI+5BW3+aSf3BknSErxmCE=;
        b=fBPY9FFdegs+2lPX70qrAeAvtNTk/tYNisHKAO3lDEPTvPydko2Rs/CMLSrLVkZs0e
         Mt1cInDirD5QtUUJ95gKEH3IJAi3oU5YsUcXNn0CyFUO07qCyqeu1CuUEgZ6MC8ttQ+V
         B7dT0mRgOvjBGOWu9wb901OuaUJrwzUp3AvJCPmvP+0sAH8Eqng71uHyRA/3R2mkTFAS
         vTR2MZJk51SmGbwaAv+lRapylI+3+uXiXqc7CROBVkJ4KZXr+ZkLDieMTFVQhP6SvH+0
         sSaq6zXmlH83qsOOwPdqMl451u0lyQAfHxboAjWlmMBDK1m1a121MQNPpxlh08t+Ry6V
         QYpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976078; x=1798580878; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eW+Q1tiVdgTweD3rDQFh+NHbSnzeaNEolDQM8sOZ5nk=;
        b=WfxPpjyapm/GMMP1x59JBMfO0m3np9HJcFcQMO5a0GZm1lD3uxT1aR5mA/e7fOEfWG
         5xtEahrsTyQo0bpzGUMAycdPiBwNovjEMUW5CNYp0u2DH/5AgrJiJjpvGzstVrJ3rOwM
         Ud0TNG/hLVzff3gCx4xdvsrObiSQ7q+8NT3ipMi3bOa9PWs8DpkoJwT+zyJmZZ5S76dg
         kSW5DmamqZcfALhcoJ1HWWWjFuPsn2OyQOCPPY3W8Zp0kapDNd8Mu3anJC4jIXxL1exp
         hkVkQuLW2a/lOQKq5jMKviMNEDWMahTwo6oUrP4wtKxhG2i0SbzZv2K5PGtJMcMaXIfB
         LYxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976078; x=1798580878;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eW+Q1tiVdgTweD3rDQFh+NHbSnzeaNEolDQM8sOZ5nk=;
        b=GgU/lnJkcYsbE+iFiyILhYzsmPx0S0ALsAl8lpLyJeCxYAn5hRdpGRW6g0ReBhIoNm
         W8WaGSuOO0oGef/2kUzEQCub7UBgMxAAEl3/aOI3Hlcph3aMCgidoZuJgIeDovSW+/gf
         lvQtKyhh2y9ffnRxdch4vh+2TOOD1sSurPtKYtrm6/KVcAz+T/rpP0gqgrGsXG8hOHCA
         6jkoOZ8P+GtSFO1Ymcd+m3W6nm51XQtQ9fANNQe/7AiDpp95XsF9+mUbE55fyo/rL6K8
         9QOCvQfkqVhen8SdMA2HdbCljNYa0OrYp6ukz1dtZsQ9+1jl5g3Dh9ODjPyPjtEYNCSR
         ngYg==
X-Gm-Message-State: AB4q+uFn1ZwM5L+KSwCpIbOlmm30hhllmhN25jasSQb6CLBWiAStIXds
	QOEU1WBanhGlvyThPYSYWr4wZLsczyzmWhxlYBTSHTvwSzqut6lOdAWO/zrxZr8JTgHZX5tipc7
	x5R0wMAWhfTtdNwOkFufwjVzJohem9dmU7Vx5b8Q=
X-Gm-Gg: AZFdTZeXm3DdOTsl4uZSgDU3nn3XYMHilehm7HJG93/mmlXM/O7FPETIXZWSkGK1x1e
	6JX7nvUiglCDbyiuHz60oFzwJyslv7zfjewkO3wxG7MviR8hM8wendnKq7dbWPNxUimE91lpzYE
	hZ4Z25ihVn3dUvg3vnQWIT/Wgiv7v1OoeYSZJ8E8LGsxP+UyIXmu9YZuQ+D7QjjPqxbC6nd99Th
	r9PgSzwGA3lyoaSxaQmKiTjML4pCfK1/422gfoOfCDGXCrsXyPMvypc0dESlKquJTVWDDfxFPod
	FUKmHHl246ZgAVgXXsobDEi9voN7N6DFDgP7JRWHtaarjf4H4WIihY45yCJyp3dizcRji9Q0Wuz
	Z4yfB0F015/MMqCEU7886Xdobat/wcfA5eqNzaVN55ircbc7+sK1/S4Y42gkQRh6PuNPHdO/ASr
	gNJ1nBOp/fWmbEaVIxv6yIUyL6aKP3SLLsrDvj
X-Received: by 2002:a2e:a99c:0:b0:3b0:3230:76df with SMTP id
 38308e7fff4ca-3c2518f700dmr9521521fa.3.1797976077861; Tue, 22 Dec 2026
 13:47:57 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Tue, 22 Dec 2026 16:47:46 -0500
X-Gm-Features: Aa3M54rhbkYI1yR0XH6Z_aJ-dMe1yNiOmTVHRdqr4-tFu3v776jXjVUBrDpaCow
Message-ID: <CAESH5ociYgKxg_v1k6EMzxW03u_GRHtzLfNmhT=o9Jo03=tSjA@mail.gmail.com>
Subject: [BUG] rust: pci: cfg_size() panics on quirk-restricted configuration spaces
To: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: linux-pci@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

Device::cfg_size() assumes that the PCI configuration space size
is either 256 or 4096 bytes. However, quirk_citrine() and
quirk_nfp6000() restricts it to 160 and 1536 bytes, respectively.

Consequently, calling cfg_size() on an affected device triggers
unreachable!().

I reproduced this panic on 7.1-rc4 (287afdc7671a) by applying
quirk_citrine() to QEMU's pci-testdev. The issue remains present
on 7.4 (c912c0c963de).

I wanted to report this finding, although I have not yet identified
an appropriate fix.

Best,
Georgios
