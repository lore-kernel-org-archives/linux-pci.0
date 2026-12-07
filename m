Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683068;
	b=BohN4iBFBQT5oO8cLYSzz+GiAm505ernE/iU5TD3wdbD7dzCf7zYZSlPOgtqMx0Ln4YJ
	 oRa0HZ47ZLv8iZ27GWjw6oQYKVB7f6trXe8cw/K2AYMkPDFZ9YjNeyITOB/3lwb7S6A1G
	 0kQ6lEYzax96OwbtELfqi8GeVnCCV3Ga1bPwOHeNZ1l+x7fBBzYfRZCZlxshj6rus2X9r
	 C6JIi14so/GA0LgG7PqGnF0Awc17tu/k+ykYwiv3yuBKC0nchiVj/vhBUOXTpcOoXqW7G
	 RQK34sDBkOs8X2zyjgg20PusPQKjbiLzT2zdjdT1CdfsOCXfP8bMnwdE7M43xr8PoCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683068;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cV+WfFR+1MQscoyGtDu3B2/YrY95Y8AR7zmsXu4e7SI=;
	b=Pmd+TrUPRmCNMJKBucFUIrhzG+48M29/MlaQsncST7OAfrArxemOE/qcenKlpzcEY5n+
	 iy1dNjcoEzNgVlNaA/EKeE9YXkyWaayA75Qpy1PIQfmUUC0t+yXgRSEzLwZq9kNlgSI+b
	 bWKcLUHkvTcsxEab3Nb1Fcdonzc3dIXA2qlSid1RQlLJ5UQVsknML1BlclIkaak3piAhj
	 +KS7tpzGOEKmT0SfLqC4MpbBbl94qSTrLjKet/wD1dKpJQnqqjhl9giwNclWzDfgTqCDG
	 cL9A6oy4JIECHK8Izt0Rw3ZjsN9e3CEFRfSuwGlyf6KmZTqvWw97YDtJXnQkbVfYGXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jjNW/3l4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D719606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 22:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjNW/3l4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6B7F1F0093B;
	Mon,  7 Dec 2026 22:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683068;
	bh=cV+WfFR+1MQscoyGtDu3B2/YrY95Y8AR7zmsXu4e7SI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jjNW/3l4MiS+dK48tXy7BhbGqmJOLi0as+7K/S7IYJaaqB1niCURNyC9fmvCGABQT
	 g2/D9JGIAjejyvCl6pzHKOSNdH5rqwzSGpG7Y1tQc7U0Mv/CFf744alfTFDdiU3O5O
	 lL3QVz6iWMj5MEPh03YMg+NV0CnJ1+jN1glNDwrwbWAfjQayP65HDYROAcLY5wPX3r
	 NTAJkbtE4xMAKs+x2LrN3C4vp38JZHcreS4lqmB9bEwp385oaaGUL3Eqbl+umM6w9M
	 DRNoZaXed0NXUhqyHfIUUliYw1qT2W4zphjfENtITWdJ/SrpDhCaKpOTv0Jut9DAFF
	 DVIyHJrocj0hw==
Message-ID: <sashiko-outbox-255310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] PCI: Handle bridge window sizing corner cases
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207213748.2954-1-ilpo.jarvinen@linux.intel.com>
References: <20261207213748.2954-1-ilpo.jarvinen@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:37:47 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 7-patch series:

- Patches 1, 2, and 4-7: no issues found.
- Patch 3 ("PCI: Don't log disabling an already disabled bridge..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207213748.2954=
-1-ilpo.jarvinen@linux.intel.com
