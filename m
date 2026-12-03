Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335357;
	b=YciFuN1ccpwE95yHOgsnneYs4llYY2qmkT6C7RV2BH8ER0NbNeMI6cBE8mptvH5QHGaP
	 IpqstcIYzGMMQ7e6Gy+IvH02X5idIs0QLAn0g+u2WQDqC/arhmBuJxBMpayUm9MdLYW4M
	 v7J87vWMkn/KG6q3imA6k4wFd34jhU/Se8Vx7a0BRtT0YBgWKud3Zl1qt41QfsB11OWVe
	 x9lVORYiBj4BcZ/zREHLTYR5AibKY+rs/l3YpWnzbqjHReVeZZ2KBE7cVICu4b1Sd7cl7
	 pyxMwTfXIFCG2CIBoKD17X3/QVXHQ3MInCSsrOMrKKIF8wmaZ3iF18mJsjCo/6achWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8UaOBnpmINVq5jc9i8rBx796X/eOFz395OKMM7lTPnk=;
	b=NNbujAPD60u93I3iLg/GS/RkxeYbsAxlwRtc2896oHWPLa3+MxCEAsFwhLXi9xcMVcI+
	 33JQQ+SXW0jxi0w2hxsGY4A8INQ+QCFZuly3+ZW6qGLga2KHGHQKZG8Tcf129P9iwikBT
	 U+u3PZWzcMdhXjFBh8oVsI++kF+A/xcTkn2IOK0p5gfQBdH2HfHyJHjL9+esiPB04YZoO
	 aienm5a0cz0budNy8uLjfX0kSxLfhEA+IGkJgbNKRi/h7YHzWQ1e9YzDG9Kz46DzMaaSY
	 +yC6D3rjcwiBS+Vt01qNidHWeSTH6Uu/aXMQR4WwBr+VAQWjjhXjg74mBw6/RVkYMBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0gmIcmD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D82606A335;
	Thu,  3 Dec 2026 22:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0gmIcmD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 999AF1F00931;
	Thu,  3 Dec 2026 22:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796335356;
	bh=8UaOBnpmINVq5jc9i8rBx796X/eOFz395OKMM7lTPnk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z0gmIcmDm9d3ceJsfunOKa9smg7RJ7VmzWqj1yy+Gkt6YyXR9It2D8bUsZRPwDBLy
	 70dst4cBlQoShjDalvvhPEGp3nTpk8dVAekDqoZKnM8yONXxxjk8tO4YY+hcqlWNpU
	 +lhfsiOIP2qSP8dAMI68pHMhPqJvu0vLzSNHcH4zcs/rar/dPN924fR+Ka0eNxtqrE
	 FCin7/oKMrbG+8bGtUN4K1e8zGzTYjBAdEOsrX959IrRuvh4Ortn0pc28z8Vj8nrZn
	 CibbPKZfrwbMcmjJKGuvdH7yZgLMwnjCGtS3tu1C21NgLhoTUoTaUINut768zaZ6el
	 OFOiH0sx86oSg==
Message-ID: <sashiko-outbox-248724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v29 0/4] rust: leds: Add led classdev abstractions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Markus Probst" <markus.probst@posteo.de>
Cc: linux-leds@vger.kernel.org, linux-pci@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261203-rust_leds-v29-0-dc8a8ccb96d7@posteo.de>
References: <20261203-rust_leds-v29-0-dc8a8ccb96d7@posteo.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 22:02:36 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patch 2: no issues found.
- Patch 1 ("rust: leds: Add basic led classdev abstractions"): 7
  potential issues (2 High, 2 Medium, 3 Low)
- Patch 3 ("rust: leds: Add multicolor classdev abstractions"): 3
  potential issues (1 Medium, 2 Low)
- Patch 4: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-rust_leds-=
v29-0-dc8a8ccb96d7@posteo.de
