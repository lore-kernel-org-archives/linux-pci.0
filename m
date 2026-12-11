Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025168;
	b=tt1rWU8p7FZIhnAlt5t6Wp5CZjnl9pWeMJkDJCFO6cb2JEu0jN+0PvCc/oUqqLqn+fv4
	 5c7X88FIYTnSYkjVEHUW4rtPcQhzuqna1dAEwND1FhJKMNCUhRo0JzZnoWPHXpot2ox5p
	 t5UMpQEJQGkhlHmQZK5CUCZzuXoSJSsWZJEY3dS4LlAkXG8WTp/1vetpV9bePTvblS44o
	 jabH6wjN6VGW7vjXBvGUY9hfGAwvHqE/28Bg7uNi1Px4e1DeERu62/kRVAHEnOyQgrlAZ
	 E4AlLU6wR8RXqgNMwNIliYVkMZeDm4LL0nZ8Xl6F2ZBmlbV9ZCBgcCXeVQSOJUTpAVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025168;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=iQ+/K7AGuE778ciuzdzmbKR1wqXTApj7okO8/kTqXsw=;
	b=YQPhhr5qp3ee4yfj3urwjgTK6NN1gZUwm4o5Mn8fFolH4M1FG2RGX220GyABz8h7vH4F
	 ZOzvrVxc+An1j+MYwReghhgSePaqN09eLFX5NhjcwF2BHB4kVN5LQN4RcAs9YbTp74uxD
	 V5i0Dhx8hJPs1I/um9yGFSdCT2pRV8GvK1fFFju4H8H5UOAT/PcePEFShnRQmWtJGc596
	 gTASI5IfbgnFEi3WpNakiUApf7LPpjdnf7fx8wpBlUdIair6VxPJoSPJTVJ7A2qHi9BMw
	 gWIeoXWTXE+vvKE3rI4vsshLdO2Wls5cIfJHmTfdYo+hs/hVjTWALlWJ6Tt+BeoP4NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mi5J2JF1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152A2606A31A;
	Fri, 11 Dec 2026 21:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mi5J2JF1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4D811F01564;
	Fri, 11 Dec 2026 21:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797025167;
	bh=iQ+/K7AGuE778ciuzdzmbKR1wqXTApj7okO8/kTqXsw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=mi5J2JF1S7aJbdO5ygdTBawvF+SUTXxtVG2+l/Zjm4S/eWnEVXO3yoOagPAJ5z09m
	 OzBdJiHPx7fH2KBTZ3N9b6u/ScCLWqCuFsbOWX6IQW6M+7i4khEuHBddIewTXwCdiI
	 yabsurJZ9CaiIB2QLFXZI/HMHpkB+mxqFrO6sswwQXD3J9l0agBTNqhvfGCWwuuZma
	 xWka8XP3eTcvkz/flPCFp8aP8YlOq4g/DU7ThtdN6Axl7Rlqy+lVELkQXt13opflTZ
	 CHWPEiqR2nH+6x9j6/+qic4WfM3ob43csoXAqf0Yq51pbMV3zvRiIfMgv2M6zvbLfx
	 8iGcixVZl6jcQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 976553809A0C;
	Fri, 11 Dec 2026 21:39:27 +0000 (UTC)
Subject: Re: [GIT PULL] PCI fixes for v7.4
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261211211759.GA2069037@bhelgaas>
References: <20261211211759.GA2069037@bhelgaas>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261211211759.GA2069037@bhelgaas>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git pci-v7.4-fixes-2
X-PR-Tracked-Commit-Id: b788bedeca21f1566725849096fee77164c8db51
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 4ec72f133408234710423aa2978cb6645137ea93
Message-Id: <179702516617.960713.4585917430406463410.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 21:39:26 +0000
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Jiri Slaby <jirislaby@kernel.org>, Niklas Cassel <cassel@kernel.org>, James Le Cuirot <chewi@gentoo.org>, Wilfred Mallawa <wilfred.mallawa@wdc.com>, Shawn Lin <shawn.lin@rock-chips.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 11 Dec 2026 15:17:59 -0600:

> git://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git pci-v7.4-fixes-2

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/4ec72f133408234710423aa2978cb6645137ea93

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
