Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565769;
	b=JFzgwIgL6klMFkRCb15qL9xfvYDrUfMxgmbqnkDVnl/ox1oB07KP2+gwLzW7QuYUXiB5
	 S5KsphkG/qq0AGoKnsU2uSwo4jMXP8oR4nzjobHwRKuNF8VQPRWu9EiRbo6lleac1zAOO
	 gfDhGPZmMRU2kFJ0yZLHkxRHosAag1b3iM629UIRhS9f1ga84/4MxmalQpW4X/d01GUg0
	 3tclQOR8Y2xHX/P3YrXCi7XLvKFSTwY9g0Z7PmRW9aSg9IvpmS+4P1mWuUO4b3EATFT1z
	 pMRCRIWCtuyo34pc6cF91yC+As13RZjxDpUDypTvhWjgJD30ZrOZVc3wbGuZs/i0dsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565769;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EUOC5flfRWqy71uusWc25ZGEhLJExh+RoA1eUV9thJI=;
	b=YIc0uQh2ZSeYQcHIknWb1rOrc7xjuuU5Q0alsQF8c+awBJllmU/IvcE2YGy8jzxJnM/0
	 7sKjPgMEZyEFjEQgFpNQ8M2KAfw4AE3+5MDPv2ilgdTfnwTBNKZBQIzEGi/155YDbP97U
	 +SxhKAYiZj8GU3fOTTxYh/kIdrTOU8R0Ikv0aB70k0vfVJlu8IdilwVLkWA6lkB8/tLMl
	 Xl0TRJVzBTIKO7YZXhd3r7P3yuLdwD5E5sBzfK8Fo8R/Kt/eP0XUGmv2tZER4jUEY2J6F
	 U1fPh/VeYKGPXQ9ialyPIwULeWKgIdsNdO9RYFkRm570HDFVggTuCb4szUqme4viCSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9VnQHTo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98582606A32F
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 03:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9VnQHTo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F87C1F000DA;
	Fri, 18 Dec 2026 03:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797565769;
	bh=EUOC5flfRWqy71uusWc25ZGEhLJExh+RoA1eUV9thJI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m9VnQHTobQCdTlzS6AhbjF8qhGqeC0uqgDQi9//16qFKhg3E0EwWwWV+ZEjbbolGj
	 ieKODNw7HXfU8ReuZdwpGPG6OnoD7vS0hZZV8Vyjaew3efnKAGGAL8XgmiREKQHpvv
	 eFRLK4enzhVo9jDtrYMqc3DkfyACteaDveH/c6zbItCRcqdhmIA2fvHCbHY0Yr/1uN
	 RpB0sezgVXR3WzaRaZiH+xRKVNOIzHro+C0fEhDE1wQBvQysS/7HdHsqaQbb7q4oyk
	 j+BRO8GmhpNhJyb8akmlT+6NbDRcSSaqp1qP1ehvDw7j9QjlbPNrIiZJLV829B8Y9g
	 T5PzLnL19Ve1w==
Message-ID: <sashiko-outbox-276673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] PCI/ERR: Release pci_bus_sem across recovery
 callbacks and disconnect on failed reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218033629.3472820-1-rathodpriyank@google.com>
References: <20261218033629.3472820-1-rathodpriyank@google.com>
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
Date: Fri, 18 Dec 2026 03:49:28 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218033629.3472=
820-1-rathodpriyank@google.com
