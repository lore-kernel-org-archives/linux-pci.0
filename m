Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412652;
	b=qHYrr6SGSfzcKhJF8JJMvHnn/EigefC0fEZ1lS/KEzYByJtnDnjhRbt6VZ8LaD6NVshy
	 aUxXe0PzYgIhuhU42DBoAvMMvGZTa0QHYKJzVZXKzWxdnmrXkOIexo0dXW/CId644DS/3
	 pX6PYqvGX09gEo+8HwqDvz/2v8olNbGQNBUS6uCob5/Fo2WBHR3nEriIIf25xf9jBLSOg
	 9OSNPQndEKs2MJbEv96tD1NtLdW/gbMovHwg02xVmKn83B4OHru1rEErqnnXMnSZOSQes
	 4IMUoYGbvNnmaG40hk85u7eLhe7QymBrd5mRtJa8LgnosSiBzGrPtZvWjW7KKA79Brg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412652;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HTZLE2kgA5gQySlU32R3/6K3xzZiTOfn0z6pS/SR99A=;
	b=xCoTFjQjtXqOKBgdqMrD9jNFkgNqyC95gwOzxMt1evkTXqfwFzQ19Zu/Cq1/kPOgpzUi
	 XxSkS/tFLxWds203X8DGxSIVNMOcRQ+4/KYhjmqCbWt2dP0nHhUSr0Dv4PE72DOuKdAZt
	 1bxb84y6MRt3rT8wt/tohXQZq80n7zHLIgWkzTapetXf/jNXxyF3x08e3DIhYATIhGF6x
	 V32VqwpSgPityYGCWmOePsFiEX/1iAqVKNC9tSmYYCogwnb1pg2rrH6v+1PzABZDXjEqm
	 xQECFp9tI3AqCHiFJXqhC9PV3kg6R1F2AGB/LDU604+KWlxGfab4Fm5b6iNIgFf+wSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HJCP/lBD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BC5606A32D
	for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 23:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJCP/lBD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D9771F000D9;
	Sun, 27 Dec 2026 23:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798412652;
	bh=HTZLE2kgA5gQySlU32R3/6K3xzZiTOfn0z6pS/SR99A=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=HJCP/lBDPIoX/sPT62TSSI3DjDIDBpCmh6fp5drOQ/MHN9KvrDiQGEWto9lsXGUsm
	 PKR/UkYkk1MpbVlCzAOxuGDEbRkBCuVh7tRJZ/3FQ3AcO+zY/tpWwZJeQ1KyeG5ZgM
	 mPXbJNhhJmf4qPlVzKh4k9XAt118XubmIPs0FTJ4pyTAzVK04xXgXCQF4sMPcopzEZ
	 8jRp9BGBDl56JbMuZVJUyWELs1JZgna9LX50DuteB7jEbRLD6L1I3mWPbU2J9ER+wg
	 bpqjSLy2a8ciPHEB1DoMpsbUfrkyH6vnnljj5BLRPWHe46RQ/xpN+mEdR9JrTt1MdE
	 3MheBTdOJwZcw==
Message-ID: <sashiko-outbox-289849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] PCI: rzg3s-host: Hardware init, link-up, and MSI
 fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: Prabhakar <prabhakar.csengg@gmail.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Date: Sun, 27 Dec 2026 23:04:12 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1, 3, 5, and 6: no issues found.
- Patch 2 ("PCI: rzg3s-host: Add LEQCTL configuration support fo..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 4 ("PCI: rzg3s-host: Configure RZ/G3E XCFGD10 register"): 1
  potential issue (1 Medium)
- Patch 7 ("PCI: rzg3s-host: Support multiple MSI receive regist..."): 5
  potential issues (3 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 2, 4, and
7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227224658.1528=
62-1-prabhakar.mahadev-lad.rj@bp.renesas.com
