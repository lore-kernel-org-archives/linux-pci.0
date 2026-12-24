Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139805;
	b=KoDjZv64/8knLOgfNN56kMmabq2ZHgeU3ZK7JSLNNItKORpK9HABYNc0j5l6lryycIgv
	 af60tgP4dIYOZk5jifbN6V0QxtOvPsS6MSAEUGcJkA4r8lN5mw1HiFqO59J77tHMaPoOZ
	 QB1fYU03oD8qRoBF2ifQWxR4MCS8LhOfPs3k4DoiFAGaJHwrZpg7j/18kvg1rsJvP8Aby
	 MXc/lhCs5aLZszHkVmOwFfAY3Q4dp5wu3qAtbEw2+xbJ2rxIfuPw35zsY4WkHmX9OyVTU
	 BKRkKfDuqwKBP11VZ6YfC6ZdH6bwnFsmtecZwTPFYQFOlE8On6YRDd78Z70e39ADxdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ReitOZNGCNALZL1Nl62JuMCeGk6pYxeLftF8zIPgIJ8=;
	b=cGZMA2gUbMUMu+999XlbVLHuFNSVJ1zf6tXukbjtGk+/kEHp1/myMyKTLfLuPSh1djwN
	 xGneqBP+2iHhEDS9KxLzq/2PkkT6v5HM84Rc6g41jXqOyqMyzlwbTN9UWpi7nFzOwTHgw
	 Sk0OZysUr4vgaHA1mRA7gaNtzfNQroZllDQNkfpX/vG6n3qv3AseAyv6GNbVtBqcx1Hj2
	 HykOcSEe8YSQbKk/VoaSWySlpi97208ekr3inU1RBA2mDfZ6RmAwcdWYI+A65PM2VlDKW
	 ICmI5/ao+GuD1d3YUXHEEx/4x2xBhORLbD05GJzu+tlI5ii18N64hPS530BoGtkU6dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1IXJJY2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D097606A324
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 19:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1IXJJY2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00C0E1F000DA;
	Thu, 24 Dec 2026 19:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798139805;
	bh=ReitOZNGCNALZL1Nl62JuMCeGk6pYxeLftF8zIPgIJ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I1IXJJY2SHqPDGHKFtKNvPAK4mf5b/um0Xa7QoA+IZ2olisSas/RNEDSL7GmwqBWz
	 mICbV9uhtaJ5WaiPih1AIm+knSx2wL38G8j1HQiZP3v7AgSr+nMs1MM0fDwNK0x7in
	 WVsmQTez9U1VddQFDmfiprgc1puri9CvhWQ6BM+DzftVG8cT6tRp8E6q6jLcPxhzRv
	 g/hweQALu+g7T2YiIAME+7t0xzB74oJu0XkV0uW9EiFbgk9/6YQU84Tyd6DtMzJtM8
	 dqolSfxkJVJvpzYd9vxzphwTadV8Z2xaMQvR9xJ4nAN1YUQtTLS9NC0J/SY+K0HGWr
	 N8q+4cc+o0a+Q==
Message-ID: <sashiko-outbox-287640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 0/2] misc: Add AMD PCIe FPGA endpoint driver using
 DT overlays
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devendar Gali" <devegali@amd.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261224185051.160503-1-devegali@amd.com>
References: <20261224185051.160503-1-devegali@amd.com>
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
Date: Thu, 24 Dec 2026 19:16:44 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("misc: Add AMD PCIe FPGA endpoint driver using DT ove..."):
  22 potential issues (8 High, 12 Medium, 2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224185051.1605=
03-1-devegali@amd.com
